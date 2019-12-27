From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Fri, 27 Dec 2019 22:44:29 +0000
Message-ID: <75888.c569358732@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-569358732
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That has the same result. `tar` seems to think the number of hard links is somehow important, no matter what. I thought maybe removing `--hard-dereference` might help, but that doesn't help either. 

This appears to have come up in other contexts, and the [solution](https://patchwork.openembedded.org/patch/91015/) there was to ignore the `tar` exit code. I'm afraid there is little else we can do.
