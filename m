From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.defaultMailServer.authPassFile: allow types.path
Date: Wed, 13 Sep 2017 19:41:00 +0000
Message-ID: <29298.rc138719095@nixpkgs.nixlore.dev>
In-Reply-To: <29298.rc138534797@nixpkgs.nixlore.dev>
References: <29298@nixpkgs.nixlore.dev> <29298.rc138534797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29298#discussion_r138719095
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -103,9 +103,9 @@ in
>        };
>  
>        authPassFile = mkOption {
> -        type = types.nullOr types.str;
> +        type = types.nullOr (types.either types.str types.path);
>          default = null;
> -        example = "/run/keys/ssmtp-authpass";
> +        example = /run/keys/ssmtp-authpass;

Exactly what I meant. Also, if this reasoning is correct, using types.str ensures that one cannot define the option with a value that allows nix to copy the file into the store at eval/build time. So it acts as a safeguard against accidentally leaking the file into the store. (Please correct me if I'm wrong.)
