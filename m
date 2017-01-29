From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 16:00:26 +0000
Message-ID: <16654.c275923371@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275923371
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh thanks and yes it was not the case for the setuid wrapper because only
one wrapper was produced, then copied. Hence the need for the *.real files
alongside the wrappers. My version prefers to statically set the source
path at compile time, producing a unique binary program for each.

I'm of the opinion that statically specifying the source path of the
executable being wrapped is exactly how we should do this given that we're
creating a potential security hole with the "wrapper".  And dynamic
generation feels very prone to security errors we may not be thinking about.

I think the inconvenience justifies the slight increase in safety and
confidence.
