From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Wed, 13 Mar 2019 10:17:25 +0000
Message-ID: <57169.rc265056639@nixpkgs.nixlore.dev>
In-Reply-To: <57169.patch.19e075b53b82@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev> <57169.patch.19e075b53b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#discussion_r265056639
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
> @@ -10,7 +10,15 @@ in buildFHSUserEnv (fhsArgs // {
>  
>    runScript = writeScript "appimage-exec" ''
>      #!${runtimeShell}
> +    if [ $# -le 0 ]; then

The number of arguments passed couldn't be less than 0, so I would prefer `-eq` here.
