From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boinc service: add to module list
Date: Thu, 08 Dec 2016 09:15:10 +0000
Message-ID: <20971.c265691212@nixpkgs.nixlore.dev>
In-Reply-To: <20971@nixpkgs.nixlore.dev>
References: <20971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20971#issuecomment-265691212
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On [line 51](https://github.com/NixOS/nixpkgs/blob/db50ae78d0f2a4e9b92181424febbd618d0c8003/nixos/modules/services/computing/boinc/client.nix#L51) there is a `ulink` tag. I'm not sure if it is valid, but grepping through nixpkgs reveals no results.
```
$ git grep '<ulink'
doc/default.nix:          | sed -e 's|<ulink url=|<link xlink:href=|' \
nixos/modules/services/computing/boinc/client.nix:          See also: <ulink url="http://boinc.berkeley.edu/wiki/Controlling_BOINC_remotely#Remote_access"/>
```
Try changing the tag to `<link xlink:href` instead.
