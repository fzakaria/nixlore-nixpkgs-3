From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 17:57:53 +0000
Message-ID: <75620.rc357930203@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893413@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357930203
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_csr/default.nix b/pkgs/servers/http/apache-modules/mod_csr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> + };
> + 
> + src = fetchurl {
> +   url = "${mod_ca.baseurl}${name}-${meta.version}${mod_ca.suffix}";
> +   sha256 = "01sdvv07kchdd6ssrmd2cbhj50qh2ibp5g5h6jy1jqbzp0b3j9ja";
> + };
> + buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
> + preBuild = "cp ${./openssl_setter_compat.h} openssl_setter_compat.h";

I've put some comments in the default.nix file -- but basically after -1.0.2t getters were introduced and part of the openssl struct's became private. 

Most of this quite esoteric - except for the algo bits around a Certificate Signing Request (which you often need to set as the CSR may request defaults ones not acceptale to the policy of the CA) -- so a fair bit of PKI code cannot be compiled against openssl post 1.0.2t (such as  openssl-1.1.0l -to openssl-1.1.0c).

I'll put the pull request for the small fix in openssl in -- though I guess that it may linger & a bigger setter replacement will be needed (and that would also repair the open-ssh patches for x509).
