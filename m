From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to disable tooltips
Date: Sat, 16 Dec 2017 17:52:11 +0000
Message-ID: <32741.c352199187@nixpkgs.nixlore.dev>
In-Reply-To: <32741@nixpkgs.nixlore.dev>
References: <32741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352199187
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given circumstances, I think this should be `true` by default until upstream fixes the issue. I don't 
think that's intended, but it's broken. (I don't have anything against donation banners per se.)

Also I don't like the remote aspect of it.

> [...] since developer doesn't want to provide tooltip disabling option.

Also upstream closed my request to provide an option to disable updates (with a partial patch) seemingly without much consideration...

> Initially I though that disableDonationTooltip would be a better name, but it seems that the developer may choose to show any tooltip (at https://tooltip.io/), so this option indeed disables the tooltip player rather than just donation tooltips.

Yes, it's the same tooltip that the developer uses to notify about Rambox updates, if I remember correctly, which is problematic by itself since we handle package updates ourselves. 

`disableTooltipIo`, `disableTooltip`, `disableTooltips`, are all good names.
