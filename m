From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Sat, 07 Jul 2018 14:37:34 +0000
Message-ID: <42937.c403219999@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403219999
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build holochain-go

@gavinrogers make sure to use `--option sandbox true` when building on Linux. It's not enabled by default but is required by Hydra to make sure that all the dependencies are declared. It's possible that when testing without the sandboxing the go toolchain will fetch these from the network directly.
