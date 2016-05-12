From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reintroduce sshd uid (fixes #10088)
Date: Thu, 12 May 2016 09:29:19 +0000
Message-ID: <15391.c218706020@nixpkgs.nixlore.dev>
In-Reply-To: <15391@nixpkgs.nixlore.dev>
References: <15391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15391#issuecomment-218706020
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix would be to allow `environment.etc.*.uid` to use user names. However, `system.activationScripts.users` is currently ordered after `system.activationScripts.etc`, so we would have to flip those around. I don't think that's a problem because AFAIK `update-users-groups.pl` doesn't depend on any static /etc files. (Probably in the past it did depend on `/etc/login.defs`.)
