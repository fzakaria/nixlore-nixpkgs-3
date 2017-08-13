From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:42:00 +0000
Message-ID: <28228.c322069335@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322069335
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I mention, my issue is that they are both controlled with the file system, and every program can mutate it without approval. Having one way being added which takes precedence over the other will lead to weird errors, which after installing an overlay, a user will not see the previously installed overlays.

This isn't true with my original proposal, I think? Either you're using `overlays.nix`, in which case imperative overlays management is effectively "off" (and the tool can know this), or you're not, and installation is never going to create it.

> Then, the idea of , was to be able to replace one directory by another. Merging overlay.nix with the overlay directory implies that the promise of no longer hold.

Yeah, I'm not sure about the merging, which is why I'd like to focus on the original proposal. Note that `<nixpkgs-overalys>` can still be a directory, so you can still replace a directory with a directory (or file) in that way.
