From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Tue, 06 Feb 2018 12:43:25 +0000
Message-ID: <30889.c363410837@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-363410837
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK! So I confirm that on 17.09 3ff874c06af1ca4ab01a374a13eb20697f3f9b31 this does work:

```nix
      qemu_test.overrideDerivation (oldAttrs: {
        buildInputs = oldAttrs.buildInputs ++ [ gtk3 gtk3.dev gettext gnome3.vte-ng ];
        configureFlags = oldAttrs.configureFlags ++ [ "--enable-gtk" ];
      })
```

So maybe this should be added to the QEMU package?

It looks muuuuuuch prettier, no ugly SDL scaling, 1 px in guest is 1 px on host, see in upstream: https://bugs.launchpad.net/qemu/+bug/504368

/cc @grahamc @volth @oxij @andir @dezgeg @fpletz
