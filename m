From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser will not launch
Date: Wed, 08 Feb 2017 21:12:34 +0000
Message-ID: <22550.c278463158@nixpkgs.nixlore.dev>
In-Reply-To: <22550@nixpkgs.nixlore.dev>
References: <22550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22550#issuecomment-278463158
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait. I've noticed the root of the problem: your wrapper executes itself for some reason.

I've checked out your NixOS version and the wrapper seems okay there. Do you install your qutebrowser via `environment.systemPackages`? I think I saw this problem long time ago (5 months maybe), maybe you have leftovers in `nix-env`?
