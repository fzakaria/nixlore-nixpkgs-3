From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sun, 29 Jul 2018 18:11:42 +0000
Message-ID: <44168.c408695217@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408695217
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we need to do this without any changes to nix-env we could perhaps retcon `outputsToInstall` to make it only apply to nix-env (i.e. replace all other usages of that in nixpkgs with say, `propagatedUserEnvPackages` except the one in mk-derivation that sets it). But https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408596701 is still more preferable.
