From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Wed, 17 May 2017 14:12:22 +0000
Message-ID: <25763.c302102726@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-302102726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 what exactly do you want to modify then? 

Python can work fine without these optional dependencies, as long as they're on `PATH`. If you need them in a Nix expression, then you can just add them to the `buildInputs` of your expression. If you need them outside a Nix expression, then you can wrap the Python interpreter so that they're added to its `PATH`. Inside Nixpkgs there is no need for adding these dependencies to `PATH` because we hardcode paths.

The only patch I could imagine is to make it fail loudly if it needs to find a library and none of these tools are available.
