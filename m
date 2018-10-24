From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Wed, 24 Oct 2018 22:57:59 +0000
Message-ID: <48927.rc227987408@nixpkgs.nixlore.dev>
In-Reply-To: <48927.rc227719255@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.rc227719255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r227987408
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/aperezdc/signify/archive/${version}.tar.gz";
> +    sha256 = "0594vyvkq176xxzaz9xbq8qs0xdnr8s9gkd1prblwpdvnzmw0xvc";
> +  };
> +
> +  doCheck = true;
> +
> +  buildInputs = [ libbsd pkgconfig ];

Cool - this forced me to learn the distinction here which has so far escaped me. It doesn't seem to be documented anywhere save a GitHub issues, which seems a bit of a shame.
