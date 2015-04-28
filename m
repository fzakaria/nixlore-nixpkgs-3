From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and dnsmasq binary
Date: Tue, 28 Apr 2015 06:18:34 +0000
Message-ID: <7593.c96939777@nixpkgs.nixlore.dev>
In-Reply-To: <7593@nixpkgs.nixlore.dev>
References: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-96939777
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make it work from the command line? You have to figure out why nm
isn't finding dnsmasq. Try running it with strace, looking at fstat or
open() calls.

On Tue, Apr 28, 2015, 1:54 AM Stroe Dan Ștefan notifications@github.com
wrote:

> It seems that I cannot share a connection through NetworkManager due to
> the following error:
> 
> start_sharing(): (enp0s10/enp0s10): failed to start dnsmasq: Could not
> find dnsmasq binary.
> 
> I have tried to make an overrideDerivation for pkgs.networkmanager, adding
> to configureFlags, after the original flags, the following one:
> 
> "--with-dnsmasq=${dnsmasq}/bin/dnsmasq"
> 
> but I still get the same message & result.
> 
> What can I do to make NetworkManager find the required binary ?
> 
> Thanks.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7593.
