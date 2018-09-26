From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 26 Sep 2018 07:24:36 +0000
Message-ID: <47182.c424613041@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424613041
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After all, the only thing the "build" is doing is transmuting one binary package into another.

I suggest to set `preferLocalBuild = true;` to disable Hydra builds even if Hydra would build packages with an unfree-redistributable license. It's >800M download after all, and the "build" operations are really trivial. It makes no sense to put it in the binary cache.
