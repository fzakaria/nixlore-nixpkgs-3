From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Fri, 18 Dec 2026 10:03:40 +0000
Message-ID: <520196.rc4975869553@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.3e2e83737b6d@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.3e2e83737b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4975869553
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218100340.sBjQXiFDYmgwFIV-QVfZK1CglBaiMJtRLdTwC0Hxg2Q@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -72,16 +78,38 @@ buildPythonPackage (finalAttrs: {
>  
>    disabledTests = [
>      # Flaky in the Nix sandbox: bridge subprocess may not bind/listen within the 10s startup timeout
> -    "bridge_api"
> +    "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
> +    "start_works_when_log_dir_cannot_be_created"
> +    "bridge_streams_what_it_can_with_the_loaded_definitions"

These tests are flaky regardless of the `dashboard` addition to the `passthru` etc right? I'd add all of the changes to this expression as part of the `python3Package.rosbag-resurrector: init` commit.
