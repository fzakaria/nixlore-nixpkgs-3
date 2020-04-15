From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Wed, 15 Apr 2020 22:59:17 +0000
Message-ID: <85317.c614321167@nixpkgs.nixlore.dev>
In-Reply-To: <85317@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#issuecomment-614321167
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good :) that said… it means that it's not possible to move back from `/var/lib` to `/var` by just switching to the previous generation, and thus I think it should be gated on `nixos.stateVersion`? Either that or leave around a symlink from `/var` to `/var/lib` upon migration, maybe?
