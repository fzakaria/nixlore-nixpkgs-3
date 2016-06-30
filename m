From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: NixOS module is broken because of /share/fish/vendor_completions.d
Date: Thu, 30 Jun 2016 09:37:47 +0000
Message-ID: <16614.c229611057@nixpkgs.nixlore.dev>
In-Reply-To: <16614@nixpkgs.nixlore.dev>
References: <16614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16614#issuecomment-229611057
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Ah, nice example. Sorry for jumping to conclusions.

I minimized my error-inducing config and ended up with this, which you should be able to reproduce the problem with:
``` sh
nix-build -E '(import <nixpkgs/nixos> { configuration = { programs.fish.enable = true;  services.xserver = { enable = true; desktopManager.kde5.enable = true; }; }; }).vm'
```
I'm not sure yet what part of KDE5 triggers the problem.

> What is the last commit where it still works? Has it worked at all in the past?

Not sure. I haven't tested older versions of nixpkgs and I am new to NixOS.
