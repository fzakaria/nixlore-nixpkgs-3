From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Sun, 23 Feb 2020 21:34:01 +0000
Message-ID: <56348.c590118852@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-590118852
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mexisme Could you please elaborate what exactly you did to solve the problem so we can reproduce it?

If you're talking about using `nix-shell`, then is that not working for you?
I haven't tried that for a fair while.

If you're talking about building as "normal" (e.g. from VSCode, or on a terminal) then I usually cheat by building in a terminal:
```bash
CC=/usr/bin/cc go   # (etc)
```
(can also do `CC=/usr/bin/clang ...`)
That works every time, so far.
I also have to do this with compiler wrappers like `ginkgo`.

In VSCode, I've tried setting some Go-lang settings, like:
```json
    "go.testEnvVars": {
        "CC": "/usr/bin/cc"
    },
    "go.toolsEnvVars": {
        "CC": "/usr/bin/cc"
    },
```

... but it seems like neither are used when running `go` directly?
