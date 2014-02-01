From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fakechroot
Date: Sat, 01 Feb 2014 16:49:46 +0000
Message-ID: <1650.c33876546@nixpkgs.nixlore.dev>
In-Reply-To: <1650@nixpkgs.nixlore.dev>
References: <1650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1650#issuecomment-33876546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Missing top-level attribute, in all-packages.nix.
2. Looks like this expression will have eval errors (in the meta section there is a missing semi-colon and "lib." used after "with stdenv.lib"). After adding the top-level attribute, please check it with

```
nix-env -f . -qa \* --meta --xml --drv-path --show-trace >/dev/null
```
