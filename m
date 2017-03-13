From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-*: remove md5 support
Date: Mon, 13 Mar 2017 12:47:14 +0000
Message-ID: <23838.c286097312@nixpkgs.nixlore.dev>
In-Reply-To: <23838@nixpkgs.nixlore.dev>
References: <23838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23838#issuecomment-286097312
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly okay (err, actually really happy) with this, but I might leave the parameter in place and add an assertion that it's empty, so we can throw a helpful error message ("we've removed md5 support from nixpkgs; please use sha256 from now on" or something) for a while, instead of just breaking it. Nix packages do exist outside of nixpkgs and I hate breaking things with no helpful errors.
