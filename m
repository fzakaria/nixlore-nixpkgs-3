From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Tue, 26 Apr 2016 18:10:27 +0000
Message-ID: <15002.c214832897@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-214832897
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra My understanding is that `symlinkJoin` will always create the sub directories, rather than (selectively) symlinking. Symlinking the entire directories causes problems where we want to create the symlink forest, and then add a file to the tree -- which wouldn't be possible (without nasty workarounds) due to the symlinked folders pointing into the immutable nix store.
