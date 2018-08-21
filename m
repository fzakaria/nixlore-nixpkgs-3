From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Tue, 21 Aug 2018 20:18:55 +0000
Message-ID: <44127.c414807957@nixpkgs.nixlore.dev>
In-Reply-To: <44127@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#issuecomment-414807957
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user creation is not guarded by the `mkIf cfg.enable` which is causing a `cfssl` user to be created on every NixOS user's system, as well as the `/var/lib/cfssl` directory.
