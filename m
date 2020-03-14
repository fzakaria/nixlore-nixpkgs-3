From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/supybot: switch to python3, enable systemd sandboxing, add option for installing plugins
Date: Sat, 14 Mar 2020 11:20:06 +0000
Message-ID: <79851.c599042914@nixpkgs.nixlore.dev>
In-Reply-To: <79851@nixpkgs.nixlore.dev>
References: <79851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79851#issuecomment-599042914
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata I finally took the time to (briefly) read some `supybot` documentation as I had never heard of this program before. I think this program does not "flow" with the way NixOS works at all when it comes to configuration. It seems like our (NixOS) definition of "configuration" means "mutable state" to upstream - and that is OK. To me having an immutable config feels like trying to make `supybot` something it is not. The program just isn't designed that way.

If a NixOS module didn't currently exist and I wanted to use this program I would likely write it to use `DynamicUser` and consider all config/state a black box NixOS shouldn't touch at all, entirely managed by `supybot` itself. I would probably only have 2 options: `enable` and something like `initialConfig` (the "initial" part being emphasized), which documents the sysadmin should simply run `supybot-wizard` and reference the file.

Sorry for `mutableConfig` option suggestion, now that I understand the program better I think that option probably isn't so useful...

That being said... I have never ran `supybot`, nor ever plan to. I think this PR is likely fine, but it probably makes sense for someone with more `supybot` experience than myself (ie. more than zero) to review this quickly too.
