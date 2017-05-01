From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toot: init at 0.8.0 (including pythonPackages.beautifulsoup4 update)
Date: Mon, 01 May 2017 20:18:33 +0000
Message-ID: <25407.rc114192784@nixpkgs.nixlore.dev>
In-Reply-To: <25407.patch.66c21e72e025@nixpkgs.nixlore.dev>
References: <25407@nixpkgs.nixlore.dev> <25407.patch.66c21e72e025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25407#discussion_r114192784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages;
> +    [ requests2 beautifulsoup4 future ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Mastodon CLI interface";
> +    homepage    = "https://github.com/ihabunek/toot";
> +    license     = licenses.mit;
> +    platforms   = platforms.unix;

no need to set platforms as it is already done correctly by `buildPythonApplication`
