From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 20:16:52 +0000
Message-ID: <520196.rc4989752607@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4989694334@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4989694334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989752607
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "resurrector" ];
> +
> +  passthru = {
> +    # this dashboard appears if you write resurrector dashboard
> +    # It's not really functional without rosbag-resurrector
> +    dashboard = buildNpmPackage {

No, it doesn't work. Anything put into the 'let in' statement can't be aware of the function output attribute set.
