From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 18:23:11 +0000
Message-ID: <520196.rc4989317109@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.fa4919ecad2e@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.fa4919ecad2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989317109
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219182311.7zpHm7N-yue4PqoRKwzs89laHTAFpD1eHJTYq6Ftf1A@z>

> diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "mcap_ros2" ];
> +
> +  meta = {
> +    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
> +    description = "mcap-ros2-support Python library";

This description isn't very descriptive. One of the reasons I preferred #530364 was the description: ‘Python library for reading and writing MCAP log files’ doesn't assume I'm already familiar with what MCAP is (a format for log files, apparently!), which is the standard a description should meet.
