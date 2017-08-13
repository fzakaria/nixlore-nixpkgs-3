From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 15:19:04 +0000
Message-ID: <28228.c322048163@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322048163
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't these arguments apply equally to config.nix? That's not easy for tools to manage either.

Yes, and that's not a reason to keep making the same mistakes.

My problem is about having precedence between the imperative (overlay directory) vs. the declarative (overlay.nix file) approaches.  This will add more confusion to any user who only wants to use nix in both ways at the same time, and I think we should aim for the least surprises, i-e merging the overlay directory with the overlay.nix file.
