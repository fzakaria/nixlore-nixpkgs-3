From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Wed, 27 Apr 2016 10:55:53 +0000
Message-ID: <15002.c215048820@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-215048820
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Symlinking the entire directories causes problems where we want to create the symlink forest, and then add a file to the tree [...]

You don't need nasty work-arounds: you can just create the files to be added in a separate derivation (e.g. `runCommand`) and add it to the paths.
