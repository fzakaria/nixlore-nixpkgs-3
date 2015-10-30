From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add record-playback
Date: Fri, 30 Oct 2015 16:36:37 +0000
Message-ID: <10652.c152580582@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652#issuecomment-152580582
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this is layering more complexity on top of `fetchgit`, which is just fundamentally broken. For those cases where you absolutely must have a `.git` tree, there is a much simpler solution: just tar the git repository (optionally pruned down to the commits you need), and use fetchurl to download it.
