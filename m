From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Mon, 05 Oct 2015 16:39:35 +0000
Message-ID: <10101.c145593888@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-145593888
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why this doesn't work for your dhcp setup but my dhcp server is
handing out leases fine with the default rpfilter settings. Does this only
affect virtual network interfaces some how?

On Mon, Oct 5, 2015, 01:25 Mathijs Kwik notifications@github.com wrote:

> I agree that's quite a common case. To fix this, we can change the
> default, document this behavior, or add an extra rule to the raw table
> (detect/accept dhcp before rpfilter). In case of the extra rule, we can
> hard-code 0.0.0.0 and udp 67, or make things more configurable.
> 
> I think adding 1 boolean (default true) option to add this exception is
> nicest.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-145461663.
