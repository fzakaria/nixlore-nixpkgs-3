From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-zip not found in nix-prefetch-scripts on macos
Date: Mon, 27 Feb 2017 18:59:13 +0000
Message-ID: <23230.c282815180@nixpkgs.nixlore.dev>
In-Reply-To: <23230@nixpkgs.nixlore.dev>
References: <23230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23230#issuecomment-282815180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mckeankylej you could use nixpkgs from git and revert this commit: `git revert 97fc806` Or you could just copy and paste the script from the commit to `~/bin/nix-prefetch-zip`. And then do `chmod +x ~/bin/nix-prefetch-zip` and add ~/bin to your PATH. Maybe the removal went to phase and we should deprecate it first before removing it.
