From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Wed, 23 Dec 2026 15:38:25 +0000
Message-ID: <505237.rc5034806700@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r5034806700
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    checkInputs = [ gtest ];
> +
> +    disabledTests = [
> +      # Timing-sensitive under Nix build load
> +      "INTEGRATION_encoder_timing"
> +      "UNIT_WorkerPool_TEST"
> +      # Signal handling is unreliable in the Nix sandbox

Pretty sure it shouldn't be?
