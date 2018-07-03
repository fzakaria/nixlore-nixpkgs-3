From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Tue, 03 Jul 2018 21:28:26 +0000
Message-ID: <42924.c402297198@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402297198
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reproduced this working without ```FLASK_ENV=1```, but when I add it in, I get the error. I've got it [a branch to demonstrate](/gavinrogers/theglastonburymap/tree/nixpkgs_issue_42924) 

If you check out that branch, ```nix-shell``` followed by ```./run_works```  works fine. Using ```./run_broken``` doesn't: seems like flask debug is making this go horribly wrong?
