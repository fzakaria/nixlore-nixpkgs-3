From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:06:31 +0000
Message-ID: <64989.rc304544674@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304544674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capturer/default.nix b/pkgs/development/python-modules/capturer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner  = "xolox";
> +    repo   = "python-capturer";
> +    rev    = version;
> +    sha256 = "07zy264xd0g7pz9sxjqcpwmrck334xcbb7wfss26lmvgdr5nhcb9";
> +  };
> +
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin

this doesn't do anything, you overwrote the check. You probably want to do a `preCheck = '' .....` instead of this.
