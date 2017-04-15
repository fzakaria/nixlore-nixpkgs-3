From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcheck: update and support rule-file.
Date: Sat, 15 Apr 2017 20:13:43 +0000
Message-ID: <24937.rc111672459@nixpkgs.nixlore.dev>
In-Reply-To: <24937.patch.7676a51559cd@nixpkgs.nixlore.dev>
References: <24937@nixpkgs.nixlore.dev> <24937.patch.7676a51559cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24937#discussion_r111672459
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cppcheck/default.nix b/pkgs/development/tools/analysis/cppcheck/default.nix
> @@ -1,18 +1,18 @@
> [...]
>    src = fetchurl {
>      url = "mirror://sourceforge/${pname}/${name}.tar.bz2";
> -    sha256 = "1l46bmzm5syfr9m5l0bqkj8lcyrynhw8gjf95s4fwhp2b7f0zisv";
> +    sha256 = "1cc60y2vjq4g88183jkan91ybzqy0n6p5ncs8z5rh6rjsvvrc9p4";
>    };
>  
> -  nativeBuildInputs = [ libxslt docbook_xsl docbook_xml_dtd_45 ];
> +  nativeBuildInputs = [ libxslt docbook_xsl docbook_xml_dtd_45 pcre ];

Does this mean cppcheck doesn't use pcre at runtime for this?
