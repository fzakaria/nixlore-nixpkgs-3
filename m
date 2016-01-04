From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 03:12:36 +0000
Message-ID: <12123.c168570687@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168570687
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry about the `-corrected` thing! I misunderstood :smile: 

Either way, with the hyphen in there, it'll still break `nix-env`'s understanding of the version (it'll think the package is called `letsencrypt-0.11` with version `corrected`). I hate that version parsing logic. We should really kill it across all our packages, but it's tricky.
