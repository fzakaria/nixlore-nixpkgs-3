From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Tue, 28 Apr 2020 11:53:23 +0000
Message-ID: <82026.c620558464@nixpkgs.nixlore.dev>
In-Reply-To: <82026@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#issuecomment-620558464
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 00:49 08.03.20, Félix Baylac-Jacqué wrote:
> Awesome, it was on my todo list!
> 
> One thing though: the systemd configuration parser won't error when
> encountering some unknown keys. That's kind of an issue when we'll
> update systemd and a key has been renamed. The module could silently
> break.
> 
> One way to mitigate that problem is to add some nixos tests and check
> that each networkd directive has indeed been applied to a test
> network. We started doing that in nixos/tests/systemd-networkd.nix.
> 
> Do you plan to add some tests for the RA/DHCPv6 setup? If you don't,
> could you please wait for me to add some RA-related tests before
> merging that?

Yes, I have some extensive test suite locally that tests the whole
IA-NA/IA-PD setup but I do not intend to commit it with this PR. It
needs a bunch of polishing. Will likely happen soon(tm) but not
immediately.
