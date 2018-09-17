From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Mon, 17 Sep 2018 15:04:41 +0000
Message-ID: <46376.c422053000@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-422053000
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr unfortunately this doesn't seem to fix `zathura` (at least not on 18.09, it's not in master yet):  https://hydra.nixos.org/build/81598308 failed at 8b04b63c76f , after this patch was just merged into 18.09. I can reproduce this locally.  What surprises me is that hydra calls it a cached failure, so this patch doesn't even change `zathura`'s derivation hash. Strange.

cc @timokau
