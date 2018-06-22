From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add checkPhase
Date: Fri, 22 Jun 2018 14:55:34 +0000
Message-ID: <42374.c399470674@nixpkgs.nixlore.dev>
In-Reply-To: <42374@nixpkgs.nixlore.dev>
References: <42374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42374#issuecomment-399470674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `checkTarget = "test"`. Also since it looks like it requires the files to be installed, `checkPhase` will not work since it runs [`before installPhase`](https://github.com/NixOS/nixpkgs/blob/25ee8e0f70d510c8a828678ae6a0a9782215d0e8/pkgs/stdenv/generic/setup.sh#L1245-L1248). You can use `doInstallCheck = true`, though. Then you will have to use [`installCheckTarget = "test"`](https://github.com/NixOS/nixpkgs/blob/25ee8e0f70d510c8a828678ae6a0a9782215d0e8/pkgs/stdenv/generic/setup.sh#L1166).
