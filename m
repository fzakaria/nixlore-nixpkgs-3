From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 11:51:43 +0000
Message-ID: <520196.rc4992809389@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4992768972@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4992768972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992809389
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    # therefore they're added ass passthru tests
> +    disabledTests = [ ];
> +    enabledTests = [
> +      "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
> +      "start_works_when_log_dir_cannot_be_created"
> +      "bridge_streams_what_it_can_with_the_loaded_definitions"
> +    ];
> +  };

I'll tinker it a bit, because the `passthru` system is designed to add new modules to your packages. I think someone who’s just tinkering around with this package—and suddenly runs `nix build .#rosbag-resurrector.flakyTests`—might actually find a use for a random list of strings that’s just attached to the package.
