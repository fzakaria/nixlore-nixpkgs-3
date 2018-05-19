From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfe: 1.2.1 -> 1.3
Date: Sat, 19 May 2018 22:03:38 +0000
Message-ID: <40785.rc189445962@nixpkgs.nixlore.dev>
In-Reply-To: <40785.patch.aaa50aefb91d@nixpkgs.nixlore.dev>
References: <40785@nixpkgs.nixlore.dev> <40785.patch.aaa50aefb91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40785#discussion_r189445962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -64,8 +64,9 @@ let
>                         debugInfo = true;
>                       };
>  
> -        lfe = lfe_1_2;
> +        lfe = lfe_1_3;
>          lfe_1_2 = lib.callLFE ../interpreters/lfe/1.2.nix { inherit erlang buildRebar3 buildHex; };
> +        lfe_1_3 = lib.callLFE ../interpreters/lfe/1.3.nix { inherit erlang buildRebar3 buildHex; };

Do we need both lfe_1_2 and 1.3? The rule of thumb is, that we usually do this for projects where multiple maintained major versions exists. This seems not the case here.
