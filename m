From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Sat, 18 Apr 2020 18:07:36 +0000
Message-ID: <73165.c615916107@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-615916107
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheSirC @worldofpeace I recently stumbled upon a same error after upgrading factorio to 0.18.18. I did some quick experiments and found that game removes files in `.factorio/temp/currently_playing` after you hit the button on error message window (which is logical, because you return to main menu and dir is called `currently_playing`). If you check the directory just after you get the error, you would see than npe.cfg file. it will be in `RR-` mode.

As a terrible workaround I just remounted `/nix/store` and manually did `chmod +rw` for `share` subfolder.
