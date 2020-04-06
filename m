From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Mon, 06 Apr 2020 02:36:04 +0000
Message-ID: <84391.c609535785@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-609535785
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this is how I'm handling the situation with `httpd`:
https://github.com/NixOS/nixpkgs/blob/92e9009172a8ae5d26a5ddc6eb0b2a8cbb394637/nixos/modules/services/web-servers/apache-httpd/default.nix#L686..L693

The sysadmin should override `serviceConfig.User` and `serviceConfig.Group` to set the master process user and group, while the `user` and `group` options set the effective user and group.
