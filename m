From: "marc-hb" <marc-hb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add record-playback
Date: Tue, 06 Feb 2024 19:24:47 +0000
Message-ID: <10652.c1930609109@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652#issuecomment-1930609109
X-GitHub-Login: marc-hb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For those cases where you absolutely must have a .git tree, there is a much simpler solution: just tar the git repository (optionally pruned down to the commits you need), and use fetchurl to download it.

Great in some cases, very slow and inefficient in other cases. Also requires hosting = another type of indirection layer.

> It would only solve some issues. 

One size does not fit all. If it did, `leaveDotGit` would not even exist in the first place.
