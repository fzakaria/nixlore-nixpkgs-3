From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:37:24 +0000
Message-ID: <62744.rc291762471@nixpkgs.nixlore.dev>
In-Reply-To: <62744.r247313243@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.r247313243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291762471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -5,8 +5,12 @@ let
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
>    };
> +  nodeSourcePackages = import ./composition-source-v10.nix {

IIRC it's a standard convention to create such a big package in its own directory rather than adding it to `development/node-packages`.
