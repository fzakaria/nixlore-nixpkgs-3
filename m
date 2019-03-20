From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olive-editor: init at 0.0.1
Date: Wed, 20 Mar 2019 21:15:12 +0000
Message-ID: <57867.c475031281@nixpkgs.nixlore.dev>
In-Reply-To: <57867@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867#issuecomment-475031281
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Can you cc some trusted users who might review and build this on Darwin? I believe known users can't build it there cause it's not sandbox. (Also, I haven't found a list of trusted users)

I am a [trusted user](https://github.com/NixOS/ofborg/blob/fdeb14f36ded7c655bdb641fbf43fa4ceb543cf6/config.public.json#L87).

It didn't build because of
```
Package ‘frei0r-plugins-1.6.1’ in /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/libraries/frei0r/default.nix:17 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.
```
I think we only need that for `stdenv.isLinux`
