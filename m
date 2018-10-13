From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Sat, 13 Oct 2018 15:42:33 +0000
Message-ID: <44441.c429551788@nixpkgs.nixlore.dev>
In-Reply-To: <44441@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#issuecomment-429551788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the following:
- `programs.{bash,zsh,fish}.shellAliases` take defaults from `environment.shellAliases`, which won't disappear if you set any custom alias.
- Defaults for `environment.shellAliases` are `l`, `ll` and `ls`, you can override these by setting `enviromnent.shellAliases.{l,ll,ls}` for all shells, or `programs.{bash,zsh,fish}.shellAliases.{l,ll,ls}` for just a specific one.
- You can unset aliases by setting the value to `null`

Solves all issues mentioned in https://github.com/NixOS/nixpkgs/issues/36282
