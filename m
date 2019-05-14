From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Tue, 14 May 2019 01:42:59 +0000
Message-ID: <51947.rc283597674@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r283597674
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -60,18 +53,26 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    users.users.thelounge = {
> +      description = "thelounge service user";
> +      group = "thelounge";
> +      home = dataDir;
> +      createHome = true;

No need for `home` and `createHome`, `StateDirectory` takes care of that.
