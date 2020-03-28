From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hibernate: disable for platforms other than x86_64
Date: Sat, 28 Mar 2020 05:37:22 +0000
Message-ID: <83425.rc399623153@nixpkgs.nixlore.dev>
In-Reply-To: <83425.patch.d85fb2841450@nixpkgs.nixlore.dev>
References: <83425@nixpkgs.nixlore.dev> <83425.patch.d85fb2841450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83425#discussion_r399623153
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -120,7 +120,7 @@ in
>    handbrake = handleTestOn ["x86_64-linux"] ./handbrake.nix {};
>    haproxy = handleTest ./haproxy.nix {};
>    hardened = handleTest ./hardened.nix {};
> -  hibernate = handleTest ./hibernate.nix {};
> +  hibernate = handleTestOn ["x86_64-linux"] ./hibernate.nix {};

could you comment with some sort of reference why it is only on x86_64-linux?
