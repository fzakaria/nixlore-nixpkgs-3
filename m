From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Sun, 25 May 2014 15:01:16 +0000
Message-ID: <2050.c44136436@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-44136436
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to use `/etc/fonts-nix` for additive changes, rather than the standard `/etc/fonts/local.conf`? Fontconfig is very sensitive to the order files are loaded. I think there's a benefit to staying as close to upstream as possible.

The version of Fontconfig in Nixpkgs now tries to load `local.conf` from the Nix store, so we would need to patch the upstream configuration to load that file by absolute rather than relative path. That's just a one-line patch. In addition, other distributions use `/etc/fonts/local.conf` for local, system-wide customization, so patching that would help integration of Nixpkgs applications on non-NixOS systems.
