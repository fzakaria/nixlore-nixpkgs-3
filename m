From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-darwin build problem
Date: Sun, 17 Apr 2016 19:38:48 +0000
Message-ID: <14704.c211093902@nixpkgs.nixlore.dev>
In-Reply-To: <14704@nixpkgs.nixlore.dev>
References: <14704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14704#issuecomment-211093902
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a broader multiple-outputs issue that shouldn't be specific to darwin. It looks like the post-install script explicitly copies `mysql_config` into `$lib/bin`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/mariadb/default.nix#L112-L115

Not sure what the proper multiple-outputs behavior here is. @vcunat, any ideas?
