From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] UNTESTED / possibly a bad idea: nixos/tinc: Don't generate an ed25519 key if an RSA key is already prese...
Date: Wed, 11 Feb 2015 06:10:55 +0000
Message-ID: <6297.c73838226@nixpkgs.nixlore.dev>
In-Reply-To: <6297@nixpkgs.nixlore.dev>
References: <6297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6297#issuecomment-73838226
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tinc only uses the ed25519 key with the experimental protocol enabled but
still requires the rsa key to exist for some reason.

On Tue, Feb 10, 2015 at 10:08 PM, James Cook notifications@github.com
wrote:

> Ah, that probably explains why tinc_pre wasn't working for me. I'm going
> to close this for now, as it sounds like it's a bit more complicated than
> this.
> 
> Still, the existing logic in tinc.nix is a bit strange: it looks like it
> always (in the tinc 1.1+ case) makes sure both an ed25519 key and an RSA
> key are present, even though it sounds like only the ed25519 key is used.
> Or maybe both are used, in which case the comments are confusing.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6297#issuecomment-73838107.
