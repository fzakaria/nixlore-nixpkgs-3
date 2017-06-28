From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:26:58 +0000
Message-ID: <26924.rc124555788@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.86d3b59a951c@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.86d3b59a951c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124555788
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/wrapper/pharo-vm.sh b/pkgs/development/pharo/wrapper/pharo-vm.sh
> @@ -0,0 +1,57 @@
> [...]
> +else
> +    echo "using default vm; image type not detected"
> +    vm=@cog32@/bin/pharo-cog
> +fi
> +
> +# Run the VM
> +set -f
> +exec -- ${vm} $@

Quoting again and also add -- to the other exec invocation.
