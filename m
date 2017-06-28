From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:25:48 +0000
Message-ID: <26924.rc124555476@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.8761ef256fdb@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.8761ef256fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124555476
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/wrapper.sh b/pkgs/development/pharo/vm/wrapper.sh
> @@ -0,0 +1,62 @@
> [...]
> +    vm=@cog-vm@/bin/pharo-cog
> +else
> +    echo "using default vm; image type not detected"
> +fi
> +
> +# Run the VM
> +set -f
> +exec ${vm} $args "$@"

${vm} also needs quotes.
