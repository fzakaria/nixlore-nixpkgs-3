From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 23:05:24 +0000
Message-ID: <520196.rc4995486880@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4995469294@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4995469294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4995486880
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  preBuild = ''
> +    npm --prefix $npmRoot run build
> +  '';
> +
> +  # The prebuilt dashboard was not functional
> +  postPatch = ''
> +    rm -rf resurrector/dashboard/static
> +  '';

It's done. :) Now, I'll go to sleep. The next time, I'll react will be in 8 hours.
