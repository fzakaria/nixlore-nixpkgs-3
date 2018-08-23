From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Thu, 23 Aug 2018 10:57:56 +0000
Message-ID: <44994.c415375162@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-415375162
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nextcloud writes its own list of trusted domains on first request to that configuration file.
After removing the configuration file and switching configuration again, it happily picked up the domain I was accessing it from and added it to the configuration file.

Does nextcloud necessary needs to be able to write that configuration on it's own, or is that something we could explicitly configure with Nix, too? Would look a bit cleaner to me if possible…
