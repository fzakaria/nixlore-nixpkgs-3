From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: update distributions
Date: Wed, 21 Feb 2018 12:12:17 +0000
Message-ID: <35176.rc169618232@nixpkgs.nixlore.dev>
In-Reply-To: <35176.patch.c811c35b9cd6@nixpkgs.nixlore.dev>
References: <35176@nixpkgs.nixlore.dev> <35176.patch.c811c35b9cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35176#discussion_r169618232
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -748,571 +748,85 @@ rec {
> [...]
> +      in rec {
> +        name = "centos-${version}-i386";
> +        fullName = "CentOS ${version} (i386)";
> +        # N.B. Switch to vault.centos.org when the next release comes out
> +        # urlPrefix = "http://vault.centos.org/${version}/os/x86_64";
> +        urlPrefix = "http://mirror.centos.org/centos-6/${version}/os/x86_64";
> +        packagesList = fetchurl rec {
> +          url = "${urlPrefix}/repodata/${sha256}-primary.xml.gz";

this returns 404 for me
