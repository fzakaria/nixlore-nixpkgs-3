From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Tue, 16 Jan 2018 11:28:33 +0000
Message-ID: <33853.rc161730173@nixpkgs.nixlore.dev>
In-Reply-To: <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r161730173
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchgit {
> +    rev = "df6caeae7d90e520478244d583cd9e60d924fb32";
> +    url = "https://github.com/gravitational/teleport";
> +    sha256 = "05f0a0z831rdn77ji5p6xd27cpyj2c2jncivaby5qkqj1w0kdpn5";
> +  };
> +  */
> +
> +  goDeps = ./deps.nix;

Try to ignore `goDeps` here, there's missing vendor scaning logic in go2nix v2. Packages from `Gopkg.lock` should be added to `deps.nix` only when they doesn't exists in `vendor` dir.
