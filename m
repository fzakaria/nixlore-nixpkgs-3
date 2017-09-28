From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Thu, 28 Sep 2017 09:09:19 +0000
Message-ID: <29873.c332776789@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-332776789
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did not help, but I am amazed how easy it is to add custom build arguments. However, I realized that `pkgs.networkmanager_strongswan` is only the NetworkManager plugin. These build flags I mentioned must be added to the build of `strongswan` itself. And then there is a build option for the strongswan NetworkManager plugin, `--with-charon=/path/to/charon-nm` which must point to the `charon-nm` inside of nix-store path of `strongswan`. At the moment this build option seems to be not set, because as can be read from my error message, `NetworkManager-strongswan` searches for this in its own folder, not in the `strongswan` folder.

Apparently my build of `strongswan` with the custom flags fails, but I think this is some sort of namespace issue?
```
configure: error: Package requirements (NetworkManager gthread-2.0 libnm_util libnm_glib libnm_glib_vpn) were not met:

No package 'NetworkManager' found
No package 'gthread-2.0' found
No package 'libnm_util' found
No package 'libnm_glib' found
No package 'libnm_glib_vpn' found
```

Edit:
I can only strongly suggest the actual maintainer of this package build to have a quick look at the link I posted, all the relevant information is there in a short and easy to understand way
