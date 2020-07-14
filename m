From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: php-fpm and nextcloud-setup services fail when nginx is not enabled
Date: Tue, 14 Jul 2020 19:24:40 +0000
Message-ID: <69261.c658367604@nixpkgs.nixlore.dev>
In-Reply-To: <69261@nixpkgs.nixlore.dev>
References: <69261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69261#issuecomment-658367604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I'm slightly confused that the `nginx` isn't enabled by default, we should definitely alter the default to `true` here.

@aanderse AFAICS this can be fixed by using a different user/group if `nginx` is disabled (currently, the `nginx` group is used for pretty much everything in the Nextcloud module)

@DavHau this is not entirely true though, see https://nixos.org/nixos/manual/index.html#module-services-nextcloud
