From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:43:06 +0000
Message-ID: <371092.rc2187026545@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187026545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705094306.5_rgsItsZwFzFxSF0rtdQN3LACBVK6aK0hzUXSKCU5I@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    repo = "mlibc";
> +    rev = "dee33115c03f2d80023651881e3814cb2d495c8d";
> +    sha256 = "sha256-Qc6VTaG34A/2uh8We0INwK753MQQ0vUloleiFsfDZRE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/managarm/mlibc/pull/1280.patch";

Please read the guidance for patches in pkgs/README.md.  Unmerged patches should be vendored.
