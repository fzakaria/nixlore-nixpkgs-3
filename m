From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 14:43:46 +0000
Message-ID: <11226.c158956378@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-158956378
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clearing up things:
- The `services.httpd.package` defaults to `pkgs.apacheHttpd`, but it does not pick the version from the `packageOverrides`. But the `aprutil` override takes effect.
- Applying the override directly in `services.httpd.package` works.

So it's like the `pkgs` passed as argument to the module is not taking in account the apacheHttpd override from `nixpkgs.config.packageOverrides`. HOWEVER: the `aprutil` override is taking effect because the assertion fails. I confirmed this.

cc @nbp
