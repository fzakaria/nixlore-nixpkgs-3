From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Fri, 07 Apr 2017 12:10:32 +0000
Message-ID: <16922.c292520132@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-292520132
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was the one that accidentally deleted my `/etc/nixops/configuration.nix` and asked on the mailing list if there was a way to restore it. Sadly, there wasn't but I was able to more-or-less restore it by snippets ([1](https://gist.github.com/awesomefireduck/1be07805081a4d7a51c527e452b87b26) and [2](https://gist.github.com/awesomefireduck/c763e168a62a0ef559a1fb9473261459)) and most of the remaining by memory. :smiley:

While I do see why it is set to `false` by default (because it would give a false sense of security[1]), I do agree with @ryantrinkle that it would be a good idea to have it set to true in newly generated configs. Perhaps with a comment that unambiguously states that only `/etc/nixos/configuration.nix` is backed-up.

[1]: which can probably be solved with [#709 on Nix: deterministic evaluation of expressions/derivations](https://github.com/NixOS/nix/pull/709) which will make it possible to determine what files `configuration.nix` includes and to back those up as well.
