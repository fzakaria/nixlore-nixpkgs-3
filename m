From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: update to 2.4
Date: Sat, 11 Nov 2017 06:05:15 +0000
Message-ID: <31343.c343643564@nixpkgs.nixlore.dev>
In-Reply-To: <31343@nixpkgs.nixlore.dev>
References: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343#issuecomment-343643564
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks a lot better. :) I only had a quick look, but it seems that build still needs a few more dependencies. What I have identified so far are squashfsTools, gzip, gnused, curl. Also it needs mount, but I'm not sure where to get it from. What I have added is in https://github.com/Moredread/nixpkgs/tree/singularity-2.4-wip @ https://github.com/NixOS/nixpkgs/commit/edba8027a9b72bb45a60cd3b23a3d81b8c47c7e1 based on your latest commit. I guess we have to go through the scripts with a fine comb for additional deps.

The scripts in bootstrap-scripts need to be wrapped as well. I used https://github.com/GodloveD/busybox for my quick test. I cloned it and ran `sudo singularity build test.simg Singularity`  in that directory.
