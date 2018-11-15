From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 19:25:17 +0000
Message-ID: <48857.rc233977058@nixpkgs.nixlore.dev>
In-Reply-To: <48857.rc233896023@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev> <48857.rc233896023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#discussion_r233977058
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2327,6 +2327,37 @@ let
> [...]
> +      sha256 = "0rmk2p3f2wz1h092anidjclh212rv3gxyk0c641qk3frlrjnw6mp";
> +    };
> +    propagatedBuildInputs = [ ExceptionClass FilePath GetoptLong LocaleMaketext Tk TryTiny X11Protocol X11ProtocolOther pkgs.coreutils pkgs.openssh pkgs.xterm ];
> +    buildInputs = [ FileSlurp FileTemp FileWhich CPANChanges TestPerlTidy TestPod TestPodCoverage Readonly TestDifferences TestDistManifest TestTrap ];
> +    preConfigure = ''
> +      for fn in bin_PL/* ; do
> +        substituteInPlace "$fn" --replace '/usr/bin/env perl' '/usr/bin/perl'
> +      done

Ah, sorry, `patchShebangs` works too and makes more sense. Fixed.
