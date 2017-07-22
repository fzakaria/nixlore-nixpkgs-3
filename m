From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Sat, 22 Jul 2017 09:49:07 +0000
Message-ID: <27426.c317171713@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-317171713
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @rnhmjoj To make it work within a submodule you would have to make a new option named `warnings` which accumulate the messages, and the definitions of these options (multiple instances of submodules) should be forwarded to the top-level `warnings` option.

https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L669
