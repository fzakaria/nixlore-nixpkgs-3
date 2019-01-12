From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 16:49:59 +0000
Message-ID: <53139.c453762503@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453762503
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the new Fontconfig file at least appear in /etc/fonts/conf.d? That would at least tell us if setting the option is effective.

Surprisingly (at least to me) it does. No idea what this "internal" means then 🙂 

Also I'm not sure which directory fontconfig uses, /etc/fonts or /run/current-system/etc/fonts? There is also /etc/fonts/2.11 which seems to be read by many (all?) applications judging from strace. /etc/fonts/2.11 is _not_ modified by adding a package to `fonts.fontconfig.confPackages`.

It's _probably_ a question of finding correct priority for the config file in presence of configs from fontconfig-penultimate.
