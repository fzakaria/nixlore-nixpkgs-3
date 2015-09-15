From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Tue, 15 Sep 2015 07:41:37 +0000
Message-ID: <9683.c140308371@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140308371
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into this more but I'm pretty sure that is something you have to
live with unless you want to disable writing to /etc/resolv.conf entirely
and possible breaking some things. You could do this in your own configs
but I don't think this is a sane default.

On Tue, Sep 15, 2015 at 12:02 AM ts468 notifications@github.com wrote:

> @wkennington https://github.com/wkennington Thanks for your help! How
> do I prevent resolvconf from adding search domains for private interfaces
> then? I've got the option of adding a domain with the expand-hosts option
> in dnsmasq, but I don't know of a way how to get rid of a domain that is
> included in /etc/resolv.conf. Does it mean I should patch resolvconf
> instead?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140299733.
