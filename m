From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4 zip extension missing
Date: Tue, 10 Dec 2019 16:38:00 +0000
Message-ID: <75427.c564119660@nixpkgs.nixlore.dev>
In-Reply-To: <75427@nixpkgs.nixlore.dev>
References: <75427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75427#issuecomment-564119660
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that php 7.4 is built without zip support... If we enable the options `--enable-zip` and `--with-libzip` (as the docs suggests: https://www.php.net/manual/en/zip.installation.php, and they haven't written that it would be any different in 7.4) we get the following warnings:
```
configure: WARNING: unrecognized options: --enable-zip, --with-libzip
```

And a PHP built without zip support... So I'm not sure what that's about...
