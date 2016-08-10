From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Wed, 10 Aug 2016 14:27:03 +0000
Message-ID: <17631.c238883595@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-238883595
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or how about this: Hydra publishes a tarball to a canonical URL with a single nix file in it containing a string with the instructions in it.

Then this default.nix calls `fetchTarball` on that path (no hash needed) if the version is too low (or provides a link to it if `fetchTarball` is missing), evaluates the contents, and then prints out the message as an error.
