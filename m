From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.input-overlay: init at 5.0.0
Date: Fri, 11 Nov 2022 14:44:11 +0000
Message-ID: <87521.rc1020280622@nixpkgs.nixlore.dev>
In-Reply-To: <87521.rc1020244087@nixpkgs.nixlore.dev>
References: <87521@nixpkgs.nixlore.dev> <87521.rc1020244087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87521#discussion_r1020280622
X-GitHub-Login: fpletz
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

The canonical name seems to be `input-overlay` which is what we should use IMHO. The pname is only the name in the nix store which is not related the attribute name in any way. It could be foobar. :stuck_out_tongue:
