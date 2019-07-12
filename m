From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 12 Jul 2019 09:17:11 +0000
Message-ID: <64543.c510815489@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-510815489
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it. It seems that `config.sample.json` is not copied to `config.json` in `riot-web`. Not sure why it has worked before and not anymore though.

This seems to create the configuration only if it is not null:

https://github.com/NixOS/nixpkgs/blob/06cf681b6a4f601990169edb8b411b611b088843/pkgs/applications/networking/instant-messengers/riot/riot-web.nix#L19

Maybe we could use the default configuration if none is provided.
