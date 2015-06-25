From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 07:12:23 +0000
Message-ID: <8494.c115134355@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115134355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changing `pkgs.(lib)mysql` is a rather mass rebuild, so it should better be filed against staging (not master).
- In #7701 it's best practice to put `"dev"` as the first output, because the first output is used when you just use `mysql` (the most typical usage is in build inputs). When you define `libmysql = mysql.dev` and then use `libmysql.lib`, it seems rather confusing and I wonder if it even works.
- Using things like `echo "$man" >> $out/nix-support/propagated-native-build-inputs` is probably useless. AFAIK it won't make manuals propagate when you put it into `systemPackages` (I've got c2fff7283 for that), and nix-env installs _all_ output if you don't specify which.
- `check_references "$dev" "$out"`: I fear these long lists will become slightly inefficient and they're rather long. For future, it would be best to have a nix primitive for that, as nix needs to do the scanning anyway (somehow extend `allowedReferences` etc.). For now, I'd at least add `-F` to grep.
- Some adjustments will probably be needed/useful when this gets into #7701, but that seems unavoidable.
