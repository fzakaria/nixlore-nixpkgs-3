From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/supybot: switch to python3, enable systemd sandboxing, add option for installing plugins
Date: Mon, 16 Mar 2020 14:52:55 +0000
Message-ID: <79851.c599580203@nixpkgs.nixlore.dev>
In-Reply-To: <79851@nixpkgs.nixlore.dev>
References: <79851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79851#issuecomment-599580203
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks for looking at this. Nowadays I probably wouldn't choose `supybot` either but don't want to spend the time rewriting plugins that I use with it and that work well.

Dropped the `mutableConfig` option. Adding `DynamicUser` might be a good idea, though there probably should be a way to turn it off in the case it breaks some plugin - there's large amount of them and most of them are going to work fine with it but probably not all. Or for the sake of compatibility with the previous version of the module. Would that warrant adding an option?
