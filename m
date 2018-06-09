From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.iproute2mac: init at 1.2.1
Date: Sat, 09 Jun 2018 20:48:21 +0000
Message-ID: <41768.rc194238641@nixpkgs.nixlore.dev>
In-Reply-To: <41768.rc194238578@nixpkgs.nixlore.dev>
References: <41768@nixpkgs.nixlore.dev> <41768.rc194238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41768#discussion_r194238641
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "iproute2mac";
> +    rev = "v${version}";
> +    sha256 = "1n6la7blbxza2m79cpnywsavhzsdv4gzdxrkly4dppyidjg6jy1h";
> +  };
> +
> +  buildInputs = [ python ];
> +
> +  __impureHostDeps = [

@LnL7 from the builder? Don't know too, I just thought I should probably document impure usages somewhere. PR updated with `__impureHostDeps` removed.
