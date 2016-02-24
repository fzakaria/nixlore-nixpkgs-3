From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-only packages in nixpkgs
Date: Wed, 24 Feb 2016 01:47:28 +0000
Message-ID: <13402.c188004595@nixpkgs.nixlore.dev>
In-Reply-To: <13402@nixpkgs.nixlore.dev>
References: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402#issuecomment-188004595
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this could be generalized even further, i.e. a way to prevent a package from being added to `systemPackages` or `nix-env -i`'d even on NixOS. Potential use cases:
- Prevent installation of libraries, since lots of newcomers will try `nix-env -i pythonPackages.numpy` and then try to use it in an interactive python session, or `nix-env -i openssl` and try to compile stuff that requires OpenSSL. It's not nice that installing them works fine but actually trying to use them like in other distros fails silently.
- Prevent installation of packages providing services and drivers; since newcomers will try to put `apache` or the NVIDIA driver into `systemPackages`, which doesn't work either.
