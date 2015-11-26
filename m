From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize input method management
Date: Thu, 26 Nov 2015 02:55:55 +0000
Message-ID: <11138.c159788547@nixpkgs.nixlore.dev>
In-Reply-To: <11138@nixpkgs.nixlore.dev>
References: <11138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11138#issuecomment-159788547
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The in-progress work is using `{input-method}-engines/{input-method}-{engine}/default.nix` to have some uniformity with [pidgin-plugins](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/instant-messengers/pidgin-plugins). 
The contributor manual is a little [vague](https://nixos.org/nixpkgs/manual/#sec-organisation) regarding this topic, so I would love to have more inputs of people aware of dos and donts on the package file hierarchy. (It could be a good occasion to add guidelines for such cases in the manual)

As a side note, current `inputmethods/mozc/default.nix` is specialized to `ibus` (`fcitx-mozc` is using a different version, dependencies and set of patches), so it is planned to be renamed to `ibus-mozc` and moved to the corresponding hierarchy .
