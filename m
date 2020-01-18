From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Sat, 18 Jan 2020 14:02:25 +0000
Message-ID: <77982.rc368228481@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228003@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r368228481
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {

Yes, but it is not correct to call it listenAddress and have it be a list of multiple addresses. Therefore, the rename is inevitable unless there is a way to listen on both with a single listenAddress specification.
