From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Tue, 10 Mar 2020 04:46:01 +0000
Message-ID: <82027.rc390093159@nixpkgs.nixlore.dev>
In-Reply-To: <82027.rc389922629@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev> <82027.rc389922629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#discussion_r390093159
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -37,7 +37,7 @@
>  with builtins;
>  
>  let
> -  args = removeAttrs args' [ "overrideModAttrs" "modSha256" "disabled" ];
> +  args = removeAttrs args' [ "overrideModAttrs" "disabled" ];

For reference, @basvandijk added it 11 months ago in 8d6fbef92a3684d5de4c09535b98d6e93be2f669
