From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Add a better description to enable options.
Date: Wed, 28 Sep 2016 04:49:47 +0000
Message-ID: <9306.c250070933@nixpkgs.nixlore.dev>
In-Reply-To: <9306@nixpkgs.nixlore.dev>
References: <9306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9306#issuecomment-250070933
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some modules do not provide `enable` options, but instead check if an option is set to a non-default value, e.g. [php-fpm](https://github.com/NixOS/nixpkgs/blob/dacc3fa98575caee3d2a5f27dfad9a8e35041382/nixos/modules/services/web-servers/phpfpm/default.nix#L108).

Maybe relying on the `meta.doc` attribute of the module, or introducing a new `meta.description` field could be a more generic way to address this?
