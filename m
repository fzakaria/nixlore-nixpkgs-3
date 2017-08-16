From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra: clean up installed documentation
Date: Wed, 16 Aug 2017 19:22:08 +0000
Message-ID: <28315.rc133542912@nixpkgs.nixlore.dev>
In-Reply-To: <28315.patch.332114ab007c@nixpkgs.nixlore.dev>
References: <28315@nixpkgs.nixlore.dev> <28315.patch.332114ab007c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28315#discussion_r133542912
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -26,6 +26,21 @@ stdenv.mkDerivation rec {
> [...]
> +    mv $out/CHANGES.txt \
> +       $out/LICENSE.txt \
> +       $out/NEWS.txt \
> +       $out/NOTICE.txt \
> +       $out/javadoc \
> +       $out/share/doc/${name}
> +
> +    if [[ -d $out/doc ]]; then

When does `$out/doc` not exists?
