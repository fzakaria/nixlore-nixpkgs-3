From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install unstable 16.03pre69762 fails
Date: Mon, 14 Mar 2016 21:00:13 +0000
Message-ID: <10230.c196519180@nixpkgs.nixlore.dev>
In-Reply-To: <10230@nixpkgs.nixlore.dev>
References: <10230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10230#issuecomment-196519180
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(**POTENTIAL WORKAROUND**)

I was running into this problem on every nix+nixpkgs version combo I tried. Sometimes it would be on a different "audit" derivation instead. The cause turned out to be that I was running nixos-install targeting a bind-mount. As soon as I switched to a loopback-mounted ext4.img, everything ran fine. I guess nixos-install has some weird mount-related internals that get broken by bind-type mounts. Another error I ran into under similar circumstances complained about something like "unshare" not working.

I really think nixos-install should support bind-mounts and even no mounts at all (just point it to an empty directory) or at least have good documentation as to why they can't be supported and give better error messages.
