From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.input-overlay: init at 5.0.0
Date: Fri, 11 Nov 2022 14:13:45 +0000
Message-ID: <87521.rc1020254766@nixpkgs.nixlore.dev>
In-Reply-To: <87521.rc1020244087@nixpkgs.nixlore.dev>
References: <87521@nixpkgs.nixlore.dev> <87521.rc1020244087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87521#discussion_r1020254766
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -31,4 +31,6 @@
>    obs-websocket = throw "obs-websocket has been removed: Functionality has been integrated into obs-studio itself.";
>  
>    wlrobs = callPackage ./wlrobs.nix { };
> +
> +  input-overlay = qt6Packages.callPackage ./input-overlay.nix { };

Is/will there be an issue when using another name than pname here with package search or sth?

I initially tried to import it with "obs-input-overlay" which won't work as it is exported as "input-overlay" this made me think something wasn't right.
