From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sat, 14 May 2016 21:44:10 +0000
Message-ID: <9081.c219253218@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-219253218
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for testing use ifconfig enp0s3 mtu 1450 (wherer enp0s3 is your network
interface name and 1450 the new MTU)

if you want to set it for the next reboot you can set it in your
/etc/nixos/configuration.nix file

{
  networking.interfaces.enp0s3.mtu = 1450;
}

​

On Sat, 14 May 2016 at 20:58 obadz notifications@github.com wrote:

> @zimbatm https://github.com/zimbatm, how do you change the MTU?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-219248362
