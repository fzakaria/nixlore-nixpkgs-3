From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Thu, 30 Apr 2020 08:53:14 +0000
Message-ID: <86281.rc417857145@nixpkgs.nixlore.dev>
In-Reply-To: <86281.rc417057676@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev> <86281.rc417057676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#discussion_r417857145
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -40,7 +40,7 @@ in buildPythonApplication rec {
>      sha256 = "1g093g0difnkjmnm91p20issdsxn9ri4c56zzddj5wfrbmhwdfag";
>    };
>  
> -  nativeBuildInputs = [ wrapGAppsHook ];
> +  nativeBuildInputs = [ wrapGAppsHook gtk3 glib ];

I tried it both ways and it seemed like they only added their environment variables when in `nativeBuildInputs`, but I don't understand why. I don't experience the issue though, so I can't test it properly. I've moved them and will ask aanderse to check both ways if it doesn't work.
