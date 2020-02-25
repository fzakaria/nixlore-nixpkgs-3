From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:45:58 +0000
Message-ID: <80931.rc383963568@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383945723@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383945723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383963568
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

Yes, using the patch for now is okay but it should be eventually fixed upstream. For that reason either a TODO comment in the source code or, better, upstream issue should be created so that the problem is not forgotten.
