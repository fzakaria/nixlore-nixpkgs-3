From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Tue, 16 Jan 2018 18:12:49 +0000
Message-ID: <33853.rc161841106@nixpkgs.nixlore.dev>
In-Reply-To: <33853.rc161730173@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.rc161730173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r161841106
X-GitHub-Login: nlewo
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

I confirm this works well without `deps.nix`.
I didn't realize `goBuildPackage` uses the `vendor` directory and I don't really know what to think about this: I like to be able to know what are the build requires by querying the Nix store and this is no longer possible when the `vendor` directorys used. But this is another story:)

For now, I think we could remove `deps.nix`.
