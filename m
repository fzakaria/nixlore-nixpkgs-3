From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Sat, 31 Jan 2015 08:08:59 +0000
Message-ID: <5966.c72309101@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72309101
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I know, I am still figuring out how to solve that, I can not just run the `update-mime-database` because on system rebuild, it would do that twice, and this command takes its time to run, probably as an input parameter like ... `pkgs.makeDefaultApps { inherit applist; updateMimeDatabase = true; };`

or there is another solution... throw out this 3 lines: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L128
like the comment is somehow suggesting that: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L125

... what do you say?
