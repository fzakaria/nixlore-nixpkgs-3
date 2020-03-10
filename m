From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Tue, 10 Mar 2020 04:27:24 +0000
Message-ID: <82027.rc390089448@nixpkgs.nixlore.dev>
In-Reply-To: <82027.rc389922629@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev> <82027.rc389922629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#discussion_r390089448
X-GitHub-Login: kalbasit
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

By looking at it with the question "do I need to hide this?" rather than the question "do I need to expose this?" then the rationale to me says to expose it because I don't find a compelling reason to keep it hidden.
