From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages without X dependencies
Date: Wed, 04 Nov 2015 09:00:13 +0000
Message-ID: <10811.c153645577@nixpkgs.nixlore.dev>
In-Reply-To: <10811@nixpkgs.nixlore.dev>
References: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811#issuecomment-153645577
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, I guess I should have posted a more complete example how to achieve the desired outcome. Put this code into your `~/.nixpkgs/config.nix` file:

```
{
  packageOverrides = super: let self = super.pkgs; in {
    emacsWithNoXPackages = super.emacsWithPackages.override { emacs = self.emacs24-nox; };
    emacsNoXPackages = self.emacsPackagesGen self.emacs24-nox self.emacsNoXPackages;
    emacsNoX = self.emacsWithNoXPackages [self.emacsNoXPackages.bbdb];
  };

}
```

Now install `nix-env -iA emacsNoX`.
