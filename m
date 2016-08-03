From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnucash gnucash-2.4.15
Date: Wed, 03 Aug 2016 01:58:49 +0000
Message-ID: <17465.c237110735@nixpkgs.nixlore.dev>
In-Reply-To: <17465@nixpkgs.nixlore.dev>
References: <17465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17465#issuecomment-237110735
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a test with a fresh user account:

```
$ nix-env -q --installed

$ nix-env -i gnucash-2.6.9
installing ‘gnucash-2.6.9’
building path(s) ‘/nix/store/qzfrnpfq6nm9lf52hac69g9nis7g0yr5-user-environment’
created 6 symlinks in user environment

$ gnucash
Found Finance::Quote version 1.38

$ # started up fine
$ nix-env --uninstall gnucash
uninstalling ‘gnucash-2.6.9’
building path(s) ‘/nix/store/s0qay9qyqrn92zayldbvvj3zrfcl7a72-user-environment’
created 0 symlinks in user environment

$ nix-env -i gnucash-2.4.15
installing ‘gnucash-2.4.15’
building path(s) ‘/nix/store/w8h9l1sm2z9a0iic5y0f1h5k7qblqfww-user-environment’
created 6 symlinks in user environment

$ gnucash

(gnucash:22625): qof-CRITICAL **: qof_object_shutdown: assertion 'object_is_initialized == TRUE' failed

$ # gives GUI error about not finding gconf stuff
```

So it looks like the newer version is pulling the dependencies in properly. I'm actually using 2.6.\* because my data files are too new for 2.4.\* .
