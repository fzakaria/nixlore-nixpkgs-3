From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: use ping/ping6 from the nix store
Date: Fri, 01 Apr 2016 14:33:06 +0000
Message-ID: <14242.c204418242@nixpkgs.nixlore.dev>
In-Reply-To: <14242@nixpkgs.nixlore.dev>
References: <14242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14242#issuecomment-204418242
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `ping` will require patching more (i.e. using other `exec` call which uses environment); I like this options less (more invasive), although this is possible.

EDIT: I meant "using `ping` from environment".

`ping` indeed wouldn't work as non-root because it uses raw packets AFAIR, but the idea is that network-manager already runs and exec's ping as root, and so `ping` would have `root` rights.
