From: "ironpinguin" <ironpinguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nexus
Date: Fri, 01 Sep 2017 05:07:19 +0000
Message-ID: <28797.rc136499854@nixpkgs.nixlore.dev>
In-Reply-To: <28797.rc136454944@nixpkgs.nixlore.dev>
References: <28797@nixpkgs.nixlore.dev> <28797.rc136454944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28797#discussion_r136499854
X-GitHub-Login: ironpinguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
> @@ -1,29 +1,48 @@
> [...]
>    name = "nexus-${version}";
> -  version = "2.12.0-01";
> +  version = "3.5.1-02";
>  
>    src = fetchurl {
> -    url = "https://sonatype-download.global.ssl.fastly.net/nexus/oss/nexus-${version}-bundle.tar.gz";
> -    sha256 = "1k3z7kwcmr1pxaxfnak99fq5s8br9zbqbfpyw1afi86ykkph4g5z";
> +    url = "https://sonatype-download.global.ssl.fastly.net/nexus/3/nexus-${version}-mac.tgz";

Yes because there are only two diffrents:
1. in .install4j folder there comes also a jre.bundle in mac style (if no local jre is installed)
2. Additional checks for jre in mac style (include fallback to jre.bundle) in startup shell script

And both has no side effects on unix systems (expect the extra 167M for the jre bundle)

I test it on my nixos box.
