From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:41:18 +0000
Message-ID: <12474.c172891860@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172891860
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan7 perhaps just make the `/usr/bin/env` path (and perhaps `/bin/sh` while we're at it) parameters to a NixOS module governing that part of the activation script that default to `coreutils` and `bash`, but don't have to be? Then just drop `env-friendly` into nixpkgs and use it for your image configurations?
