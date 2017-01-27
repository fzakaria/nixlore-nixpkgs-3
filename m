From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Fri, 27 Jan 2017 12:20:58 +0000
Message-ID: <22165.rc98192705@nixpkgs.nixlore.dev>
In-Reply-To: <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98192705
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgroonga/default.nix b/pkgs/servers/sql/postgresql/pgroonga/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -D pgroonga.so -t $out/lib/
> +    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Is a PostgreSQL extension to use Groonga as the index";

`"Is a" -> "A"`
