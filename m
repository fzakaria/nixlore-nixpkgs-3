From: "sigrlami" <sigrlami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Wed, 07 Aug 2019 22:07:41 +0000
Message-ID: <58132.c519286700@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-519286700
X-GitHub-Login: sigrlami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I was able to track down this issue it's because Fedora uses newer version of ssh. Is there a way to override ssh library used within `nix`? My `$GIT_SSH` pointing to right place but on deploy it uses nix-based binary with system wide config which lead to an error.
