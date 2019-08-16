From: "mb21" <mb21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No SSL certificates in nix-shell --pure
Date: Fri, 16 Aug 2019 12:20:13 +0000
Message-ID: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716
X-GitHub-Login: mb21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On macOS, SSL certificates work when using `nix-shell`, but are non-existing in `nix-shell --pure`.

**To Reproduce**
```
nix-shell -p curl --pure

curl https://google.com
curl: (77) error setting certificate verify locations:
  CAfile: /no-cert-file.crt
  CApath: none
```

But this doesn't seem limited to `curl`.



**Metadata**
`nix run nixpkgs.nix-info -c nix-info -m` output:

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(maurobieg): `"nixpkgs-19.09pre188239.c0e56afddbc"`
 - nixpkgs: `/Users/maurobieg/.nix-defexpr/channels/nixpkgs`
```

Is this expected? If so, feel free to close this issue.

Maybe related to https://github.com/NixOS/nix/issues/921?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66716
