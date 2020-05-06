From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdagent: fixing 90s timeout on shutdown
Date: Wed, 06 May 2020 05:49:59 +0000
Message-ID: <85853.rc420557992@nixpkgs.nixlore.dev>
In-Reply-To: <85853.patch.facbf402ac3e@nixpkgs.nixlore.dev>
References: <85853@nixpkgs.nixlore.dev> <85853.patch.facbf402ac3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85853#discussion_r420557992
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
> @@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0n9k2kna2gd1zi6jv45zsp2jlv439nz5l5jjijirxqaycwi74srf";
>    };
>    NIX_CFLAGS_COMPILE = [ "-Wno-error=address-of-packed-member" ];
> +  patchFlags = [ "-uNp1" ];
> +  patches = [ ./timeout.diff ];

```suggestion
  # included in the next release.
  patches = [ ./timeout.diff ];
```
