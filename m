From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 11:35:31 +0000
Message-ID: <520196.rc4992742775@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992742775
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220113531.j44-2co7QJYHZPTI5kIfMXD43Nqvxr28TBm3cbS8b-E@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +  # this dashboard appears if you write resurrector dashboard
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
> +    hash = "sha256-n1oPgRiC5UKeFVZQVh6l1x5CqUXf5PqmI1yUpA+yziY=";
> +  };
> +
> +  npmRoot = "resurrector/dashboard/app";

Excellent, exactly what I was thinking of!
