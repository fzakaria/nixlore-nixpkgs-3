From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 13:54:58 +0000
Message-ID: <8247.c305193906@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305193906
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin  Yes, I am willing to write such documentation. But I have no idea where it belongs.
Let's start here:

About certificates management, we want to configure globally the list of trusted certificates.
We call this set of certificates the CA bundle or the CA store.
As certificates should be allowed to change without recompiling the whole nixpkgs, they are not hardcoded as a dependency of the packages, but resolved dynamically during execution.

As we cannot recompile the nix package set for every distro around here, we want a fixed procedure working on NixOS and on other linux distros. The procedure can vary across architectures, as a different package set will be built anyway on a different arch. For example, we can have different defaults on darwin.

Also, the idea is to avoid altering the upstream intended behavior. In particular, we should not override command line options with our NIX_SSL_CERT_FILE variable.
To keep things simple, we prefer to have only the lower ssl libraries managing default certificates, and let other program get their default CA store from these libraries.
However, it is not easy because historically openssl provided no default CA store, and all the applications have taken the habit of trying of trying a list of usual store locations until they find one. For these, we can patch them to use the defaults from the underlying library, or tho patch them to use nix default bundle finding algorithm.

In nix, the correct way to look for the default CA store, is to look at $NIX_SSL_CERT_FILE, if defined, and then default to  `/etc/ssl/certs/ca-certificates.crt`.
The underlying idea is that packages outside of NixOS should always be executed within the environment defined by nix-profile.sh, which "Set[s] $NIX_SSL_CERT_FILE so that Nixpkgs applications like curl work". On NixOS, the default makes sense.


By derogation to that rule, on darwin it is preferred to default to `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` (see openssl package) because the other default makes no sense yet, and there is no penalty for specifying an alternate default. 
I personally consider the above trick as a pure hack, but it just works for now (see https://github.com/NixOS/nixpkgs/pull/23723 and https://github.com/NixOS/nixpkgs/pull/24203).
If NixOS is ever ported to darwin, then this default will have to change back to `/etc/ssl/certs/ca-certificates.crt`.

--------------------------

TL;DR (So, what should we do for our packages ?)

1. Packages should be configured or patched to ask the default store location to the underlying ssl library, or just let the library pick it without interfering. Lists of hardcoded locations may be removed. 
1. When it is not possible or sufficient, the package should duplicate the above procedure to find the correct default store location (first NIX_SSL_CERT_FILE, then the architecture dependent default).

Yes, gnutls should be patched, but the priority has been put on curl, git and the underlying openssl as these are needed by nix itself. Now that the crisis has calmed, and that we have a clear view of the situation, we could open a tracking issue with all the packages that need attention.
