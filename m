From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 29 Mar 2019 16:58:24 +0000
Message-ID: <58552.c478073326@nixpkgs.nixlore.dev>
In-Reply-To: <58552@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#issuecomment-478073326
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is backwards compatible like this, because previously deluge wasn't passed the `-c` option, in which case in uses the config file at the default location, which is `~/.config/deluge/core.conf`. So by now generating it in NixOS and passing it via `-c` means everyone's configuration will be reset to the default specified here.
