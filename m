From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Wed, 23 Dec 2026 19:15:47 +0000
Message-ID: <606316.rc5037444959@nixpkgs.nixlore.dev>
In-Reply-To: <606316.patch.4cbc25bf1796@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.patch.4cbc25bf1796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5037444959
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223191547.Wi7dSlf3Yqp3SAA7TwK-pNkYleXU2K5OsnhXYsQjoUI@z>

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ctestFlags = [
> +    "-L"
> +    "^fast$"
> +    "--no-tests=error"
> +  ];
> +
> +  disabledTests = [
> +    # Hardware dependent tests?

These failed on my ancient hardware, hopefully nothing fails on the runners. I haven't tried running these on a machine without a ROCM target available, as I have no idea if we sandbox that hardware or not.
