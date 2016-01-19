From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:33:29 +0000
Message-ID: <12474.c172889707@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172889707
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If packages rely on that path, then they are broken and should be fixed. That path exists solely for NixOS users who want to write portable scripts that need to call, say bash, […]

This is literally all of my goal: removing the leniency from `/usr/bin/env` so that is its sole purpose.

> If these programs are installed through Nix, then they should not depend on `/usr/bin/env` in the first place due to `patchShebangs`.

Yup, so let's enforce that.
