From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Sat, 23 Apr 2016 03:21:01 +0000
Message-ID: <14860.c213658698@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-213658698
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In relation to the [font example](https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-212840568), you might be interested by how the input methods plugins option [description](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/ibus.nix#L26) is generated. (It use the attribute set trick you described)

Also the input method packages option use an [extended package type](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/ibus.nix#L8) that check a meta attribute of the package so an unrelated package cannot be used. (the main motivation was that different input methods have similar plugins names so it is easy to mistake a `ibus` plugin with a `fcitx` one)

In the input method case, it would be nice and more flexible to generate the option description by automatically selecting packages with the right meta attribute, but as far as I know there is no cheap way to do that at the moment.
