From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 18:49:19 +0000
Message-ID: <520196.rc4989422163@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.93d09d1f1fe7@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.93d09d1f1fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989422163
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219184919.0rfGWImA_V2xOnDRz3PEb_TRLbaqr3XWn7MrAtgSxcM@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +        cp -r ../static $out
> +        runHook postInstall
> +      '';
> +    };

I'm just helpless with this. On the one hand, this should be his own package. On the other hand, it wouldn't really work as it's own package, because it's just a graphical frontend to rosbac resurrector.
