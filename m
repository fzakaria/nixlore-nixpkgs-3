From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Tue, 15 Dec 2015 09:08:55 +0000
Message-ID: <11658.c164694063@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164694063
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The copying is done because libvirtd apparently must be able to write to the config files (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/libvirtd.nix#L127). I think we should try to improve that situation somehow, but not open the door for even more mutability like this PR does.
