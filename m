From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade goes to tty1
Date: Sat, 04 Aug 2018 17:53:56 +0000
Message-ID: <39791.c410466598@nixpkgs.nixlore.dev>
In-Reply-To: <39791@nixpkgs.nixlore.dev>
References: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791#issuecomment-410466598
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon Sorry, I've completely forgotten to answer... :o There was no need to test it (but ofc it never hurts) but thanks for your offer :)

I initially thought that this wouldn't matter anymore but it turned out that 18.03 still has a unit file for `system.slice` (missed that when I initially checked it...). https://github.com/NixOS/nixpkgs/pull/43682 (also backported to 18.03) should prevent this problem from occurring again (when switching from 18.03 to 18.09). I'm closing this issue, if you don't mind, since it should be solved by now (at least for 18.03 -> 18.09/nixos-unstable).
