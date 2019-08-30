From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Fri, 30 Aug 2019 16:46:00 +0000
Message-ID: <67636.c526670388@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-526670388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to achieve 

> because i want to use the same overlays for all my computers (with nix-env) but have things specific to each computers (using conditions) in the overlays and have those options defined in configuration.nix

then I find it hard to believe that

> The thing is that it isn't possible to go the other way arround for what i'm trying to do...

Again, the packages can have options. In the configuration files of the various machines (be it in a module or `environment.systemPackages` you override the packages with whatever machine specific flags you have. This is the normal way of working.
