From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: bundle the webui assets and build the new React UI
Date: Wed, 04 Dec 2019 15:03:36 +0000
Message-ID: <74987.c561684989@nixpkgs.nixlore.dev>
In-Reply-To: <74987@nixpkgs.nixlore.dev>
References: <74987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74987#issuecomment-561684989
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet, but I expect it will be within a few versions, it's intended to be a full replacement. Some light patching will also be required to have the assets bundling work without building the new UI.

The 12K lines of code is a general problem with JavaScript and Nix as far as I can tell. Many of the URLs in there are actually already cached on cache.nixos.org, so I expect we have a few overlapping gigantic lock files in nixpkgs.
