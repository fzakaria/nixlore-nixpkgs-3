From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFE(nixos): Add generic target for internet accessibility
Date: Tue, 29 Oct 2019 14:43:11 +0000
Message-ID: <70960.c547455148@nixpkgs.nixlore.dev>
In-Reply-To: <70960@nixpkgs.nixlore.dev>
References: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960#issuecomment-547455148
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree - I don't see this as a NixOS-specific issue. Encouraging a discussion upstream might be a way to go to, but it's hard to do right.

How do you define  "being online"? Is it the existence of an IPv4 (and IPv6?) default route? What about Captive Portals? Enterprise Networks requiring proxies? What should happen if that state changes during script execution?

I'd recommend making your script tolerant to non-available network, and make it retry gracefully (or let it fail, but let systemd take care of retrying). Your script might know best which endpoints it tries to reach, and whether the connection succeeded or not.
