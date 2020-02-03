From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 03 Feb 2020 07:36:39 +0000
Message-ID: <78967.c581277307@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#issuecomment-581277307
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible to mount source as a volume?
```
...
src = ./some_directory;
```
should make `$src` to point to `/source`, which can be then binded to hosts `./some_directory`. Obviously, when `src` is specified, `unpackPhase` and `patchPhase` should be run manually.
