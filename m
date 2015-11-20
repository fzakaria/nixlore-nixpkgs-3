From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using emacs24WithPackages with overrides
Date: Fri, 20 Nov 2015 09:52:37 +0000
Message-ID: <11004.c158341868@nixpkgs.nixlore.dev>
In-Reply-To: <11004@nixpkgs.nixlore.dev>
References: <11004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11004#issuecomment-158341868
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example from the other ticket was:

```
{
  packageOverrides = super: let self = super.pkgs; in {
    emacsWithNoXPackages = super.emacsWithPackages.override { emacs = self.emacs24-nox; };
    emacsNoXPackages = self.emacsPackagesGen self.emacs24-nox self.emacsNoXPackages;
    emacsNoX = self.emacsWithNoXPackages [self.emacsNoXPackages.bbdb];
  };

}
```

I hope that clarifies things. Hopefully, this will become much easier when https://github.com/NixOS/nixpkgs/issues/10819 is implemented.
