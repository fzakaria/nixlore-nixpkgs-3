From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 13:02:45 +0000
Message-ID: <959.c44834047@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44834047
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra If you want to apply a certain vim configuration for all users, in most operating systems you just edit the /etc/vimrc file (as opposed to the per-user configuration in ~/.vim/vimrc).

In NixOS, however, the idiomatic way to apply a certain configuration for all users is through /etc/nixos/configuration.nix, rather than directly editing files in /etc. So I needed a way to do that, and that's why I initially developed this feature. 

The wrapper was done to avoid rebuilding vim every time you change the vim configuration.
