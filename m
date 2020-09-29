From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Allow mutable shells for declarative users
Date: Tue, 29 Sep 2020 05:19:35 +0000
Message-ID: <41966.c700432594@nixpkgs.nixlore.dev>
In-Reply-To: <41966@nixpkgs.nixlore.dev>
References: <41966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41966#issuecomment-700432594
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@typetetris https://github.com/NixOS/nixpkgs/pull/51270 was mainly for non-declarative users. You can get both behaviors:
- if you set the shell for a user in the NixOS config to some actual shell, that shell should be applied on every nixos-rebuild
- if you set a null shell for a user in the NixOS config, NixOS won't enforce any given shell for them and they can change it as they wish
