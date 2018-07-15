From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Sun, 15 Jul 2018 15:05:16 +0000
Message-ID: <43442.c405097928@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-405097928
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I tested this with the dependency tree of a project as a sanity check and didn't notice any problems.
The build time does indeed increase significantly because of the tests, but it's not like it was long already. Shouldn't we be running some of the tests anyway?

```diff
-nix-build -A python27 --check  0.17s user 0.08s system 0% cpu 1:39.95 total
-nix-build -A python36 --check  0.19s user 0.10s system 0% cpu 1:34.19 total
+nix-build -A python27 --check  0.19s user 0.09s system 0% cpu 15:40.69 total
+nix-build -A python36 --check  0.23s user 0.12s system 0% cpu 28:26.26 total
```
