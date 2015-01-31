From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't activate php in httpd
Date: Sat, 31 Jan 2015 11:52:34 +0000
Message-ID: <6073.c72314875@nixpkgs.nixlore.dev>
In-Reply-To: <6073@nixpkgs.nixlore.dev>
References: <6073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6073#issuecomment-72314875
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's exactly what `enablePHP` should do (see in nixpkgs/nixos/modules/services/web-servers/apache-httpd/default.nix:338)

 ++ optional enablePHP { name = "php5"; path = "${php}/modules/libphp5.so"; }

However, `enablePHP` is not available when  I do services.httpd.enablePHP = `true`.
(It doesn't appear either when I do `man configuration.nix`).
