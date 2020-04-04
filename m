From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Sat, 04 Apr 2020 22:51:00 +0000
Message-ID: <48881.c609099847@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-609099847
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you won't easily be able to disable nginx, as it'll be enabled by the nextcloud module automatically.

That's not right AFAICS. You can declare `services.nextcloud.nginx.enable = false`.

So, as far as I understand, this issue is about the case where nextcloud is enabled, but nginx is disabled (and therefore phpfpm tries to use the non-existing `nginx` group), right?

In that case we could make nextcloud's group configurable (and set `nginx` as default) and throw an eval-error if `services.nginx` is disabled and no alternative value is declared, right? But @aanderse is IMHO more experienced with phpfpm and probably has a better idea :)
