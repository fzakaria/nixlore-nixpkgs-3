From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.humanize: platforms = linux and darwin
Date: Sun, 11 Mar 2018 07:28:56 +0000
Message-ID: <36787.rc173645663@nixpkgs.nixlore.dev>
In-Reply-To: <36787.patch.95260be5bd96@nixpkgs.nixlore.dev>
References: <36787@nixpkgs.nixlore.dev> <36787.patch.95260be5bd96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36787#discussion_r173645663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4878,7 +4878,7 @@ in {
>        homepage = https://github.com/jmoiron/humanize;
>        license = licenses.mit;
>        maintainers = with maintainers; [ matthiasbeyer ];
> -      platforms = platforms.linux; # can only test on linux
> +      platforms = with platforms; linux ++ darwin; # can only test on linux

This line should be dropped entirely as it is the default value.
