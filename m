From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taskserver not updating it's config
Date: Sun, 12 Feb 2017 17:16:46 +0000
Message-ID: <22705.c279232951@nixpkgs.nixlore.dev>
In-Reply-To: <22705@nixpkgs.nixlore.dev>
References: <22705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22705#issuecomment-279232951
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this has the implication that it requires manual intervention by people that have already deployed Taskserver in that they need to replace the include path of the config file.

I'd suggest adding a new option to `taskd server`, like `-c <configfile>`  and use it to refer to the store path directly. We can still use `include` within our own generated configuration file to refer to the one within the `dataDir`.
