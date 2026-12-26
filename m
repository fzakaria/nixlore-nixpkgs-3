From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, clean up
Date: Sat, 26 Dec 2026 12:58:00 +0000
Message-ID: <593818.rc5060616875@nixpkgs.nixlore.dev>
In-Reply-To: <593818.rc5060510509@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev> <593818.rc5060510509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#discussion_r5060616875
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -71,17 +71,20 @@ in
> [...]
> -              "${systemd}"
> -              "${pkgs.symlinkJoin {
> -                name = "systemd";
> -                paths = [ systemd ];
> -              }}"
> -            ];
> -          };
> +          pkgs.runCommand "50-coredump.conf"

We can leave this as-is, yes. 

My idea was to propose a deprecation for the whole function later because there are better options available for almost all use cases, so then we might as well completely rid nixpkgs of it to start with (this is the last use site as far as I know). New use is advised against in the release note and [maybe we'll get it enforced in nixpkgs-vet as well](https://github.com/NixOS/nixpkgs-vet/issues/337). I don't see the point of leaving one instance of doing things this way - it's just one more thing to learn about - when the alternative also looks pretty clean to me (and will be cleaner when `runCommand` and friends have strictDeps/structuredAttrs by default).

Alternatively we could still allow the old `replacements` to be used for longer (it's not used in nixpkgs) but warn on *any* use of the function to start the deprecation process now without the additional code churn to remove `replacements`; when I first made this PR the lack of strictDeps/structuredAttrs was hindering https://github.com/NixOS/nixpkgs/issues/205690, but now that almost all uses have been replaced I'm not too bothered. Then we do need to keep this commit though, but we won't need additional changes in nixpkgs-vet.

Or I can drop the commit if you really don't like it :)
