From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Fri, 10 Mar 2017 12:35:11 +0000
Message-ID: <23058.rc105388125@nixpkgs.nixlore.dev>
In-Reply-To: <23058.patch.3e660a339630@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev> <23058.patch.3e660a339630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#discussion_r105388125
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -1,21 +1,27 @@
> -{ stdenv, fetchgit, python2Packages, gnupg1orig, makeWrapper, openssl }:
> +{ stdenv, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
>  
>  python2Packages.buildPythonApplication rec {
>    name = "mailpile-${version}";
> -  version = "0.4.1";
> +  version = "0.5.x-git-master-20170301";

```
pname = "mailpile";
version = "unstable-2017-03-01";
name = "${pname}-${version}";
```
