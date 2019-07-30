From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Tue, 30 Jul 2019 21:05:43 +0000
Message-ID: <64400.c516595630@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-516595630
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change; it looks like CMake is determined that it knows better in the case where a library has no `SONAME`. This is annoying for us, since under Nix, packages are not relocatable by definition, so there's no reason to try and prevent it. I think ideally we would get CMake to provide a way to disable this behaviour.

On the other hand, I don't know whether there's any particular reason that our Lua libraries don't have a SONAME in the first place. Presumably this is standard Lua behaviour and nobody needed it since they weren't linking in the first place.
