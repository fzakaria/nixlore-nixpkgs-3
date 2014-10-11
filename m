From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 11 Oct 2014 17:09:38 +0000
Message-ID: <2411.c58756772@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-58756772
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is that `pythonFull` is a `buildEnv` where `python` is a derivation. Leaves terrible user experience. I'd like to move buildEnv from `pythonFull` into name `pythonFullWithPackages` where `pythonFull` would just enable all extra modules. @peti how does that sound for your use case?
