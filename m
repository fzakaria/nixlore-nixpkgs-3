From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara player: init at 0.9.3
Date: Thu, 13 Oct 2016 12:54:01 +0000
Message-ID: <19509.rc83208486@nixpkgs.nixlore.dev>
In-Reply-To: <19509.patch.a2c8ac8a16b6@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev> <19509.patch.a2c8ac8a16b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509#discussion_r83208486
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14301,6 +14301,9 @@ in
>      vte = gnome3.vte;
>    };
>  
> +  sayonara  = callPackage ../applications/audio/sayonara {
> +    inherit (gst_all_1) gst-plugins-base gst-plugins-bad gst-plugins-ugly; };

Inheriting `gstreamer` might also make sense.
