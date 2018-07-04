From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autorandr: make default target in systemd service configurable
Date: Wed, 04 Jul 2018 14:58:14 +0000
Message-ID: <42398.c402502734@nixpkgs.nixlore.dev>
In-Reply-To: <42398@nixpkgs.nixlore.dev>
References: <42398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42398#issuecomment-402502734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to not have to rebuild autorandr on `defaultTarget` changes with a wrapper that symlinks everything, except the systemd file, which would be the only one patched. A neat way of doing this is to use `symlinkJoin { paths = [ autorandr ]; postBuild = ''wrapProgram ..."; ... }`. What do you think of this?
