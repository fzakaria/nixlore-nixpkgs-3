From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: applications are affected by PYTHONPATH
Date: Wed, 29 Jun 2016 15:00:42 +0000
Message-ID: <16591.c229384079@nixpkgs.nixlore.dev>
In-Reply-To: <16591@nixpkgs.nixlore.dev>
References: <16591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16591#issuecomment-229384079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know `nix-shell` sets `PYTHONPATH`, so you would know this will happen. Of course it is nice if it wouldn't but it does. 

I can imagine with Nix you expect better, but this would happen on other systems as well. If you set `PYTHONPATH`, then other Python applications will break. How do you suggest to protect Python applications from `PYTHONPATH`? Maybe we should unset `PYTHONPATH` in the wrapper first? 
https://github.com/NixOS/nixpkgs/pull/13721
