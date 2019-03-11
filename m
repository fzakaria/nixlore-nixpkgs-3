From: "w4" <w4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: non-HTTPS vhosts are broken
Date: Mon, 11 Mar 2019 08:34:47 +0000
Message-ID: <57324.c471448303@nixpkgs.nixlore.dev>
In-Reply-To: <57324@nixpkgs.nixlore.dev>
References: <57324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57324#issuecomment-471448303
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is as simple as changing http2 to default to false in

https://github.com/NixOS/nixpkgs/blob/04425c62230a1c8e60e61c9c0d4c564d40ebd263/nixos/modules/services/web-servers/nginx/vhost-options.nix#L140-L152

or setting it yourself in your vhost block.

Is there a way we can make this default to true if we're using SSL and default to false if we're not but **not** override it like the previous functionality?
