From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Wed, 26 Sep 2018 04:11:14 +0000
Message-ID: <47376.rc220421782@nixpkgs.nixlore.dev>
In-Reply-To: <47376.rc220404184@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.rc220404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r220421782
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/allure/default.nix b/pkgs/development/tools/allure/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ jre ];
> +
> +  src = fetchurl {
> +    url = "https://dl.bintray.com/qameta/generic/io/qameta/allure/${pname}/${version}/${pname}-${version}.tgz";
> +    sha256 = "181996wayplpmss5x4kiilpr4wg1mnbzbv88kr8kv3j22gwygx0g";
> +  };

#17342 : Seems to be related to this (that is, if we really want to go with the sources approach).
