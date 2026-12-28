From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefetch-npm-deps: transient network errors during response body reads bypass retries
Date: Mon, 28 Dec 2026 03:10:45 +0000
Message-ID: <608320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608320
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031045.1WMutvR2PorBDf1xA49ctUQ-883KIyUSGoXWrSyJM1A@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`prefetch-npm-deps` fails immediately when a transient network error occurs while reading the HTTP response body, even though the download is wrapped in an exponential backoff retry loop.

This can cause an entire `fetchNpmDeps` build to fail because of a single interrupted tarball download, even when retrying the same URL would succeed.

This appears to undermine the retry behavior intended by #260011.

### Steps to reproduce

The following reproducer starts a local HTTP server that resets the TCP connection after sending part of the response body on the first request. All subsequent requests return the complete response.

No external npm registry or unreliable network connection is required.
```bash
ref=github:NixOS/nixpkgs/cdaea047fcab9e534ffff5011e32872ec500665d
nix shell "$ref#prefetch-npm-deps" "$ref#python3" -c python3 - <<'PY'
import base64, hashlib, json, socket, struct, subprocess, tempfile, threading, time
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Length", "3")
        self.end_headers()
        if not self.server.failed:
            self.server.failed = True
            self.wfile.write(b"a")
            time.sleep(0.2)
            self.connection.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER,
                                       struct.pack("ii", 1, 0))
            self.connection.close()
            return
        self.wfile.write(b"abc")

server = HTTPServer(("127.0.0.1", 0), Handler)
server.failed = False
threading.Thread(target=server.serve_forever, daemon=True).start()

with tempfile.TemporaryDirectory() as tmp:
    lock = Path(tmp) / "package-lock.json"
    lock.write_text(json.dumps({
        "lockfileVersion": 3,
        "packages": {"node_modules/test": {
            "version": "1.0.0",
            "resolved": f"http://127.0.0.1:{server.server_port}/test.tgz",
            "integrity": "sha512-" + base64.b64encode(hashlib.sha512(b"abc").digest()).decode()
        }}
    }))
    raise SystemExit(subprocess.call(["prefetch-npm-deps", str(lock)]))
PY
```
Only one GET request is made, and `prefetch-npm-deps` exits with status 1.

### Expected behaviour

Transient network errors encountered while reading the response body should be subject to the same retry policy as network errors encountered when establishing the request.

The reproducer should make a second GET request and successfully return a hash.

### Screenshots

_No response_

### Relevant log output
```console
127.0.0.1 - - [28/Dec/2026 11:02:44] "GET /test.tgz HTTP/1.1" 200 -
Error: couldn't fetch node_modules/test at http://127.0.0.1:32765/test.tgz: unknown error

Caused by:
    [56] Failure when receiving data from the peer
```
### Additional context

While investigating this, I also found a separate issue with how isahc classifies HTTP/2 stream errors (sagebind/isahc#657).

The reproducer above uses HTTP/1.x and does not depend on that issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-cachyos-lto, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source`

### Notify maintainers

@winterqt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608320
