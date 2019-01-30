From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Wed, 30 Jan 2019 15:04:12 +0000
Message-ID: <54739.rc252293800@nixpkgs.nixlore.dev>
In-Reply-To: <54739.rc252040795@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.rc252040795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r252293800
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -35,7 +37,9 @@ buildPythonPackage rec {
> [...]
>  
> -  meta = {
> -    broken = true; # 2018-11-04
> +  meta = with stdenv.lib; {
> +    description = "The SyncServer server software, as used by Firefox Sync";
> +    homepage = "https://github.com/mozilla-services/server-syncstorage";
> +    license = licenses.mpl20;
>    };

Yes. I added myself to `meta.maintainers`.
