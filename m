From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 16:05:04 +0000
Message-ID: <42291.c398805151@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398805151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that requiring `mkForce` in

```
  services.gnome3.gnome-keyring.enable = pkgs.lib.mkForce false;
```

is a right thing at the moment, as it ensures user is aware of the risks.

---

Checking the build logs of gnome-keyring, gcr, libsecret, pinentry and gnupg, only the lattermost mentions smartcards and they are enabled. The Debian wiki talks about `pinentry-gnome` which you should be able to enable as follows:

```nix
  nixpkgs = {
    overlays = [
      (self: super: {
        pinentry = super.pinentry_gnome;
      })
    ];
  };
```

Unfortunately, this might cause a massive rebuild. (@fpletz worked on a reducing the rebuild needs but so far has not finished the effort.)
