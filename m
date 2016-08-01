From: "ibrahimsag" <ibrahimsag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Mon, 01 Aug 2016 10:15:21 +0000
Message-ID: <17208.c236542856@nixpkgs.nixlore.dev>
In-Reply-To: <17208@nixpkgs.nixlore.dev>
References: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-236542856
X-GitHub-Login: ibrahimsag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can someone sketch the implementation of a pre-switch hook?
can we at least run a command like the following, between `nixos-rebuild build` and `nixos-rebuild switch` manually?
`> {$new_nginx_store_dir}/bin/nginx -t -c {$new_nginx_config_store_dir} -p /var/spool/nginx`

Edit: question then becomes how do i get the new store directory values with `nix-store` or something similar?
