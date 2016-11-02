From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Wed, 02 Nov 2016 19:05:17 +0000
Message-ID: <18401.c257967225@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-257967225
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found two bits which might be related:
- `bundix -d` will include the dependencies into `gemset.nix`
- `bundlerEnv` supports a parameter `gemConfig` which can be used if special tweaks are needed, default seems to be here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix

For my case using `-d` to generate `gemset.nix` did the trick.
