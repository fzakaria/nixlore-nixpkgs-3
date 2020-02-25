From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:19:46 +0000
Message-ID: <80931.rc383945723@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383945723
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns";

This URL is not stable (it is obtained from `HEAD` of the `community.git` repository), you need to pin it to a certain commit e.g. `https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns&id=c15e81742c93e24c47de59a956f1d0d0f7156f0a`.
