From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableACME without SSL can result in wrong certificate being served
Date: Sat, 11 Mar 2017 12:17:16 +0000
Message-ID: <23711.c285863192@nixpkgs.nixlore.dev>
In-Reply-To: <23711@nixpkgs.nixlore.dev>
References: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711#issuecomment-285863192
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, forceSSL may cause issues bootstrapping the initial certificate (at least it seemed to in one case; I'm not positive).

Can **not** confirm this. I use `enableACME = true;` and `forceSSL = true;` without enableSSL all the time and never had any issues getting a certificate issued.

Perhaps we should force the user to select a default vhost with `services.nginx.virtualHosts.<name>.default` ? It is good practice to set this anyway because it selects which certificate is used for non SNI capable clients.
