From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: http-based fetchgit url
Date: Tue, 07 Apr 2015 09:54:22 +0000
Message-ID: <7206.c90492133@nixpkgs.nixlore.dev>
In-Reply-To: <7206@nixpkgs.nixlore.dev>
References: <7206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7206#issuecomment-90492133
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar the `url` is still a git repo. It resolves fine and I can successfully build the package with `nix-build -A xdg_utils`. But Travis build fails during the compilation of [mkvtoolnix#L2747](https://travis-ci.org/NixOS/nixpkgs/builds/57439806#L2747):
```
g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
builder for ‘/nix/store/8ifn7h0v7cp7jrwplc6239d8cq0dzchk-mkvtoolnix-7.8.0.drv’ failed with exit code 4
```
