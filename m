From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Sun, 16 Apr 2017 19:53:07 +0000
Message-ID: <24433.c294370664@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-294370664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, right, the EDNS entry [may only be present in the additional section](https://tools.ietf.org/html/rfc2671#section-4.1).  Does the problematic router serve as DNS forwarder is it just mangling packets passing through?

**Side notes** &ndash; if you wonder why I'm so reluctant to switch the default back to `false`... Open-source DNS vendors will likely be moving against servers without EDNS(0) support, i.e. dropping compatibility in about a year from now, though AFAIK that might not affect the last "DNS hop" from the final client to the first DNS resolver/forwarder.  I must say I'm personally getting annoyed when designing workarounds for broken devices/SW, because that decreases the pressure on correct implementation (things just work again).
