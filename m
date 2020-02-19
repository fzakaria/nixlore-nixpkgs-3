From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice doesn't come with the en-us dictionary
Date: Wed, 19 Feb 2020 14:40:08 +0000
Message-ID: <26234.c588266742@nixpkgs.nixlore.dev>
In-Reply-To: <26234@nixpkgs.nixlore.dev>
References: <26234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26234#issuecomment-588266742
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure either, I suppose it tries to merge with master before building? Either way, if you have local copy of the nixpkgs repository you can build the package by checking out the branch and then running `nix-build . -A libreoffice` in the repo directory, hopefully the (older version of) main package will download from Hydra and the shell wrapper will be placed in `result`.
