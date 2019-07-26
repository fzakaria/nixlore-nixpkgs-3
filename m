From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unzip: CVE-2019-13232"
Date: Fri, 26 Jul 2019 08:52:14 +0000
Message-ID: <65393.c515367968@nixpkgs.nixlore.dev>
In-Reply-To: <65393@nixpkgs.nixlore.dev>
References: <65393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65393#issuecomment-515367968
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra managed to do most of the rebuilds already and basically completed `x86_64-linux` ones, so for now I would still merge this to master (as it's a faster solution).

- Gradle `*.jar` files: [upstream claims they'll fix them](https://github.com/gradle/gradle/issues/9990#issuecomment-513130062); ATM I'm unable to estimate the impact on NixPkgs
- a Firefox-specific problem can be worked around by [yet another zip patch](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=932404#44)

I still think we don't need to hurry that much with fixing this CVE in master, so we can e.g. spin a separate Hydra jobset to look at _our_ regressions or something, though it seems likely that with https://github.com/dtzWill/nixpkgs/commit/93a8985bf5696cce25824cb95c70a07b779e98a6 there will be very few of them (and we can add the Firefox-specific commit, too).
