From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: minor cleanup changes
Date: Sat, 14 Oct 2017 12:01:04 +0000
Message-ID: <30401.rc144692835@nixpkgs.nixlore.dev>
In-Reply-To: <30401.rc144690130@nixpkgs.nixlore.dev>
References: <30401@nixpkgs.nixlore.dev> <30401.rc144690130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30401#discussion_r144692835
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -47,9 +51,9 @@ stdenv.mkDerivation rec {
>    # like pgpring, pgpewrap, ...
>    NIX_LDFLAGS = "-lidn";
>  
> -  configureScript = "./prepare";
> -
> -  enableParallelBuilding = true;
> +  postInstall = ''
> +    ln -s $out/bin/neomutt $out/bin/mutt

I agree that surprise is bad in this case. I am not yet convinced of a situation where I will be using `mutt` and `neomutt` on the same machine and thus would not want that symlink... Neomutt should be pretty much capable of doing whatever mutt does (more or less).
While I prefer having the compatibility (for now) how would you go about this in the long term?
As far as I can see ArchLinux (AUR) is still lacking any kind of action regarding the latest release. Gentoo has been moving the `neomutt` naming for a while now (https://gitweb.gentoo.org/repo/gentoo.git/tree/mail-client/neomutt). As far as I can tell they do not maintain any backwards compatibility in this case.

I think introducing `neomutt` as the name of the binary early is a good thing. (As has been done here since it is just a symlink)
Keeping `mutt` as an alias around on the long run is debatable. For the purpose of keeping legacy craft small dropping it (at some point) is probably good.

Is there any kind of deprecation warning we can produce when someone is calling `mutt` instead of `neomutt`? Making the `mutt` (binary / script) a wrapper around neomutt that spits out a warning?
