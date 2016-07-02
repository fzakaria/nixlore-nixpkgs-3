From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake broken
Date: Sat, 02 Jul 2016 21:41:34 +0000
Message-ID: <15978.c230123354@nixpkgs.nixlore.dev>
In-Reply-To: <15978@nixpkgs.nixlore.dev>
References: <15978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15978#issuecomment-230123354
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: installing `gnome.GConf` or `gnome3.gconf` either globally or locally through nix-env is the only thing that was required for me. I've fixed the issue for my package by adding gconf to `propagatedUserEnvPkgs`. I've tested and this works for guake, too.

I've provided a patch https://github.com/NixOS/nixpkgs/pull/16670.
