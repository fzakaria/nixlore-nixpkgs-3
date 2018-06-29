From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Fri, 29 Jun 2018 23:48:49 +0000
Message-ID: <42677.c401500132@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401500132
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't these env vars usually set up after this point and potentially in the sessions themselves? I for example have a ~/.xsession file that ends up setting the correct `XDG_DATA_HOME`, which happens here: https://github.com/NixOS/nixpkgs/blob/9137f83880a209b9e2e308b1a27486026e8aac4f/nixos/modules/services/x11/display-managers/default.nix#L132-L135
So this script doesn't even get the chance to see the correct env vars.
