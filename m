From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv: Don't put man pages into `doc` outputs
Date: Sun, 06 Aug 2017 09:47:31 +0000
Message-ID: <27424.rc131538808@nixpkgs.nixlore.dev>
In-Reply-To: <27424.patch.03d37dc38835@nixpkgs.nixlore.dev>
References: <27424@nixpkgs.nixlore.dev> <27424.patch.03d37dc38835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27424#discussion_r131538808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -30,7 +30,7 @@ let self = _self // overrides; _self = with self; {
>        url = "mirror://cpan/authors/id/P/PE/PETDANCE/${name}.tar.gz";
>        sha256 = "0ifbmbfvagfi76i7vjpggs2hrbqqisd14f5zizan6cbdn8dl5z2g";
>      };
> -    outputs = ["out" "doc"];
> +    outputs = ["out" "man"];

I'm not convinced that such a tiny man page (16k) is actually worth the overhead of another output.  EDIT: to be clear, it's just a nitpick and I don't have a strong opinion on this.
