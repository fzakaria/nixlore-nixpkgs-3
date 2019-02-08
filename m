From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net_snmp: 5.7.3 -> 5.8
Date: Fri, 08 Feb 2019 17:24:58 +0000
Message-ID: <54616.rc255164175@nixpkgs.nixlore.dev>
In-Reply-To: <54616.rc251193560@nixpkgs.nixlore.dev>
References: <54616@nixpkgs.nixlore.dev> <54616.rc251193560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54616#discussion_r255164175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/net-snmp/default.nix b/pkgs/servers/monitoring/net-snmp/default.nix
> @@ -14,37 +14,33 @@ stdenv.mkDerivation rec {
> [...]
>    in [
> -    (fetchAlpinePatch "CVE-2015-5621.patch" "05098jyvd9ddr5q26z7scbbvk1bk6x4agpjm6pyprvpc1zpi0y09")
> -    (fetchAlpinePatch "fix-Makefile-PL.patch" "14ilnkj3cr6mpi242hrmmmv8nv4dj0fdgn42qfk9aa7scwsc0lc7")
>      (fetchAlpinePatch "fix-includes.patch" "0zpkbb6k366qpq4dax5wknwprhwnhighcp402mlm7950d39zfa3m")
>      (fetchAlpinePatch "netsnmp-swinst-crash.patch" "0gh164wy6zfiwiszh58fsvr25k0ns14r3099664qykgpmickkqid")
> -    (fetchAlpinePatch "remove-U64-typedef.patch" "1msxyhcqkvhqa03dwb50288g7f6nbrcd9cs036m9xc8jdgjb8k8j")
> -    ./CVE-2018-18065.patch
> +    ./0001-no-network-tests.patch

Especially since the `doCheck = false;` comment is "Tries to use networking", which suggests that the patch is indeed not doing its job…
