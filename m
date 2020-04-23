From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdagent: fixing 90s timeout on shutdown
Date: Thu, 23 Apr 2020 17:12:46 +0000
Message-ID: <85853.rc413975868@nixpkgs.nixlore.dev>
In-Reply-To: <85853.patch.facbf402ac3e@nixpkgs.nixlore.dev>
References: <85853@nixpkgs.nixlore.dev> <85853.patch.facbf402ac3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85853#discussion_r413975868
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
> @@ -8,6 +8,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0n9k2kna2gd1zi6jv45zsp2jlv439nz5l5jjijirxqaycwi74srf";
>    };
>    NIX_CFLAGS_COMPILE = [ "-Wno-error=address-of-packed-member" ];
> +  patches = [
> +    # included in the next release
> +    (fetchpatch { url = "https://gitlab.freedesktop.org/spice/linux/vd_agent/-/commit/7b0435ef66af088c1a1be20b6bc6b0fcb76e4e1a.patch"; sha256 = "<FIXME>";})
> +    (fetchpatch { url = "https://gitlab.freedesktop.org/spice/linux/vd_agent/-/commit/9b8c0ebb9fb573e6ce3c5416371509f416503d0c.patch"; sha256 = "<FIXME>";})

Just so you don't forget: these two hashes need to be changed.

Also, you need to specify `fetchpatch` in the arguments at the top of the file in order to use it.

Also also, you can drop `timeout.diff` because of this change :)
