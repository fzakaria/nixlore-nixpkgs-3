From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/opensmtpd: bump test (&build) timeout to 30m from 30s
Date: Sat, 29 Feb 2020 18:35:24 +0000
Message-ID: <81060.c592979945@nixpkgs.nixlore.dev>
In-Reply-To: <81060@nixpkgs.nixlore.dev>
References: <81060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81060#issuecomment-592979945
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 03:59 26.02.20, Léo Gaspard wrote:
> Not sure what you mean by “the timeout propagates,” but if memory
> serves me right, I had just grepped for another `meta.timeout` setting
> somewhere else, built that other thing, and then used proportionality
> to set the `meta.timeout` option for the opensmtpd test.

In the NixOS release channel the opensmtpd package might only be built
because of the test depending on it. In that case all of the builds
required by the test will inherit the timeout set on the test. It might
work in some cases because a nixpkgs job might have built the binary
beforehand and the test isn't release critical.

NixOS VM tests rarely ever finish in 30s on hydra. Those build machines
might be very busy and execution usually takes multiple minutes. The 30s
limit is therefore not really appropirate of those either.


> So I'm not setting an r+ because I'm not sure I get the issue, but
> don't have any reason to reject this change either :)

Let me know if the above explanation did help.
