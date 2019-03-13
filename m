From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Wed, 13 Mar 2019 10:24:26 +0000
Message-ID: <57169.rc265059477@nixpkgs.nixlore.dev>
In-Reply-To: <57169.patch.19e075b53b82@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev> <57169.patch.19e075b53b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#discussion_r265059477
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
> +      echo "Uage: $0 FILE [OPTION...]"

Should be "Usage"
