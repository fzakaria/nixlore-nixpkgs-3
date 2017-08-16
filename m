From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra: clean up installed documentation
Date: Wed, 16 Aug 2017 20:37:40 +0000
Message-ID: <28315.rc133560087@nixpkgs.nixlore.dev>
In-Reply-To: <28315.rc133542912@nixpkgs.nixlore.dev>
References: <28315@nixpkgs.nixlore.dev> <28315.rc133542912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28315#discussion_r133560087
X-GitHub-Login: rycee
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

In `cassandra_2_1`. From Nixpkgs without this PR applied:

```
rycee@beta:~/devel/nixpkgs$ nix-build -A cassandra_2_1
/nix/store/hjnsq3q2rd2c1bzkyfamij8g032rllgz-cassandra-2.1.15
rycee@beta:~/devel/nixpkgs$ ls result
bin          conf       javadoc  LICENSE.txt  NOTICE.txt  tools
CHANGES.txt  interface  lib      NEWS.txt     pylib
```
