From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Wed, 20 Nov 2019 13:33:01 +0000
Message-ID: <73332.c556004896@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-556004896
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! @juselius’s suggestion alone did not work for me either, even after stopping gpg-agent.

However, inspired by [this](https://github.com/NixOS/nixpkgs/issues/35464#issue-299933469), I executed

```
gpgconf --reload gpg-agent
gpg-connect-agent /bye
```

… and it worked again (I cannot quite reproduce which command did it exactly though).

In my `configuration.nix`:
```
programs.gnupg.agent.enable = true;
programs.gnupg.package = (pkgs.gnupg.override { guiSupport = true; });
```

In my `home.nix`:
```
services.gpg-agent = {
  enable = true;
  extraConfig = "pinentry-program ${pkgs.pinentry-gtk2}/bin/pinentry";
};
```

EDIT: I'm not sure at all which parts of this configuration are actually necessary—I was experimenting wildly to finally get passwords out of my password-store again.
