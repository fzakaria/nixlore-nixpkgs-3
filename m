From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 20:01:29 +0000
Message-ID: <520196.rc4989694334@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.155e2b057c0a@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.155e2b057c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989694334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219200129.x-rx9VPCMEy7GS9L8DCBBqaDuQvFG6z7ee5bT2JPsEc@z>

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

I am pretty sure it should be possible to make the `npmDepsHash` part of the `python3Packages.rosbag-resurrector` package, and then even `nix-update` will automatically pick it up when after it updates the hash of the `src`. I'm incapable of doing that myself and instruct you exactly how to do it, but an AI will surely help.
