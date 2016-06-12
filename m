From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 14:33:58 +0000
Message-ID: <15531.c225438279@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225438279
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can start `goa-daemon` manually, by running `$(nix-build '<nixpkgs>' -A gnome3.gnome_online_accounts)/libexec/goa-daemon`. It doesn't seem to have an explicit debug flag, but just running it from a terminal might be enough to see more error messages from it. I'd be curious if restarting `goa-daemon` suffices to make your gnome settings functional without relogging (probably not).
I don't know about how gnome usually starts goa-daemon (presumably somewhere withing gnome-session). Gnome's internals are somewhat hairy and not fully documented. You might have luck asking for tips on debugging this on `irc.gnome.org`.

However, before doing any of this, I'd strongly suggest verifying with the latest release. That is `3.20.1`. You can try gnome 3.20 by using the following package override:
```
nixpkgs.config.packageOverrides = pkgs : {
  gnome3 = pkgs.gnome3_20;
};
```
