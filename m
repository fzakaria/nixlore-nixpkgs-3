From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 05 Dec 2018 17:01:46 +0000
Message-ID: <51444.c444561837@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-444561837
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some reproducible failures (new compared against [trunk](https://hydra.nixos.org/eval/1493389)):

- [x] [libmemcached](https://hydra.nixos.org/build/85464574/nixlog/1) complains about missing `-lkrb5` just like `spice`

- [ ] [nss_pam_ldapd](https://hydra.nixos.org/build/85464844/nixlog/1): the failing code block is [hidden behind `HAVE_GSS_KRB5_CCACHE_NAME`](https://arthurdejong.org/git/nss-pam-ldapd/tree/nslcd/cfg.c#n573), which configure sets, `checking for gss_krb5_ccache_name... yes`. This isn't the case on [master](https://hydra.nixos.org/build/84916884/nixlog/1). Most likely the same root cause as `spice` ie. `cyrus_sasl` upgrade.  Adding `libkrb5`  fixes this build too, but shouldn't really be necessary.

- [x] [notmuch](https://hydra.nixos.org/build/85476622/nixlog/1) failing tests. Looks lke a python version mixup, probably caused by `gmime3` propagating `glib` which is now python3. Switching to python3 fixes the build, but I would guess there might be stuff depending on the python2 bindings? (Edit: probably caused by `glib` upgrade)

- [ ] [syncthing](https://hydra.nixos.org/build/85417361/nixlog/1) [syncthing-relay](https://hydra.nixos.org/build/85420508/nixlog/1)

- [ ]  [gnustep.base](https://hydra.nixos.org/build/85403714/nixlog/1) complains about `libffi`  not working

- [ ]  [gtkgnutella](https://hydra.nixos.org/build/85478711/nixlog/1)
