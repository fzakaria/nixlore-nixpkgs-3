From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: init at 1.6.15
Date: Thu, 30 Mar 2017 23:47:58 +0000
Message-ID: <24490.rc109063558@nixpkgs.nixlore.dev>
In-Reply-To: <24490.patch.6b0736b01df9@nixpkgs.nixlore.dev>
References: <24490@nixpkgs.nixlore.dev> <24490.patch.6b0736b01df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24490#discussion_r109063558
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfdump/default.nix b/pkgs/tools/networking/nfdump/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Tools for working with netflow data";
> +    longDescription = ''
> +      nfdump is a set of tools for working with netflow data.
> +    '';
> +    homepage = https://github.com/phaag/nfdump;
> +    license = with licenses; bsd3;
> +    maintainers = with maintainers; [ takikawa ];

Since it is one person, and one maintainer, don't use with ....; []
