From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Sun, 31 Dec 2017 01:56:59 +0000
Message-ID: <32720.c354580266@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-354580266
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer 

You might be recursively importing the whole project (with artefacts in `./target` etc.) which doesn't work well with `nix`. You can see `filters` I use in https://github.com/NixOS/nixpkgs/issues/31172

But for `carnix`, you could try wiping your `target` first or something.
