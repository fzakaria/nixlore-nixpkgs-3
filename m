From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:30:29 +0000
Message-ID: <520196.rc4917283971@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.4604bd676caf@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.4604bd676caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917283971
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173029.LUukiqaGyiU6nBvsHWR9YjDW0VmcOjrNxA5QRyQxtH8@z>

> diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "foxglove";
> +    repo = "mcap";
> +    tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
> +    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";

This hash is identical to mcap's. That's correct today, because both tags point to commit ceaf05f1c33a. But if only one package is  updated and the hash isn't recomputed, Nix silently reuses the old source. Recompute both on every update.
