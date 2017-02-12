From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taskserver not updating it's config
Date: Sun, 12 Feb 2017 17:43:46 +0000
Message-ID: <22705.c279234805@nixpkgs.nixlore.dev>
In-Reply-To: <22705@nixpkgs.nixlore.dev>
References: <22705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22705#issuecomment-279234805
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the config file is expected to be mutable, so I'd suggest the latter and instead of creating a config file which is simply included, let's shovel all configuration items into the command line, what do you think?

However, this still leads to some breakage in existing deployments if the config file refers to a store path that doesn't exist anymore and I'd like to avoid weird fixups like:

```
sed -i -e '\!^include ${builtins.storeDir}!d' "${cfg.dataDir}/config"
```
