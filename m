From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service dhparams-init fails
Date: Tue, 07 Mar 2017 13:01:56 +0000
Message-ID: <23508.c284715170@nixpkgs.nixlore.dev>
In-Reply-To: <23508@nixpkgs.nixlore.dev>
References: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508#issuecomment-284715170
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line just removes all empty directories in `${cfg.path}`, that's required to be enabled on every system in order to clean up after removing all elements from `security.dhparams` and achieve actual reproducibility (leaving empty directories would be leaving state that should not be present if dhparams hadn't been added beforehand).

As `${cfg.path}` can be configured, it's not possible to just put an exception for `/var/lib`, but it never being empty protects it from being removed.

That said, it's weird it causes a FAILURE, as `-p --ignore-fail-on-non-empty` is specifically designed to allow removing all empty directories, not failing on a non-empty directory. I guess it doesn't correctly handle the case of trying to remove a mounted directory, as trying it with `mkdir /tmp/foo && rmdir -p --ignore-fail-on-non-empty /tmp/foo` causes the same issue for me.

It's possible to remove this line (which doesn't have perfect reproducibility anyway, as it doesn't handle the case of someone changing the cfg.path between two activations), that would leave an empty directory `/var/lib/dhparams` on the machine which added then removed dhparams. Another solution is to just add `> /dev/null 2>&1 || true`, as it's not actually dangerous (to the best of my knowledge) and is just plain scary for no real reason (no non-empty directory can be removed by rmdir)

What do you think about these options?
