From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 21:39:08 +0000
Message-ID: <17501.c239937496@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239937496
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts util-linux contains several executables that are traditionally installed with the suid bit set, such as `su`, `mount` &c. I think it's fair for upstream to assume the ability to set the expected bits upon install (these being system utilities, the install is rightly considered a privileged operation). In the Nix world, this is merely pointless, it is only when grsec is brought into it that a problem occurs (and then only under specific configurations).

If you care to, you could propose a patch that removed the `chmod +s` from the util-linux build, but I'd consider that too invasive and entirely the wrong place to address the issue, but someone else might agree with it.
