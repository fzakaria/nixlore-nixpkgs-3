From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:31:56 +0000
Message-ID: <520196.rc4917305718@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.e23b5da33fd2@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.e23b5da33fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917305718
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173156.nEEamiX7VM75U4Cq-0X_UeGHqxDJuONt390sd8Pt90g@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchLFS = true;
> +  };
> +
> +  sourceRoot = "source/python/mcap";
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm

setuptools-scm isn't needed: upstream's pyproject.toml requires only setuptools and wheel. Remove it here and from the arguments
