From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Wed, 26 Sep 2018 01:35:33 +0000
Message-ID: <47376.rc220404184@nixpkgs.nixlore.dev>
In-Reply-To: <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r220404184
X-GitHub-Login: bhipple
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

Since this is an open source project and the source code is available, we generally prefer to build from source instead of downloading and re-distributing binaries.

https://github.com/allure-framework/allure-java

There ought to be a handful of other gradle built projects floating around, but IIRC the Java toolchain in Nix could use some love and improvement to bring it up to speed with the other languages.  (There's also maven2nix for maven project generation.)
