From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Tue, 23 Jun 2020 22:14:45 +0000
Message-ID: <77982.rc444538633@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228003@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r444538633
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {

I agree with Graham, backwards compatibility is somewhat broken anyways by the type change and its best to be explicit about it. Failing at evaluation time with an obvious error and an obvious fix is a relatively cheap backwards-incompatible change from a user perspective.
