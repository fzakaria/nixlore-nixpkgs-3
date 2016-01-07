From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Thu, 07 Jan 2016 08:52:59 +0000
Message-ID: <11503.c169600469@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-169600469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I will try to remove the old paredit.

What is the new way of getting emacs without any X dependencies
(e.g. for ARM, where it takes ages to compile X stuff)?
This used to work for me:

  emacsWithPackagesNox = emacsWithPackages.override {emacs = self.emacs24-nox;};
  emacsPackagesNox = self.emacsPackagesGen self.emacs24-nox self.emacsPackagesNox;
  emacs24PackagesNgNox = self.recurseIntoAttrs (self.emacsPackagesNgGen self.emacs24-nox);
  emacsNox = self.emacsWithPackagesNox [
    self.emacsPackagesNox.bbdb
    self.emacsPackagesNox.magit
    self.emacs24PackagesNgNox.paredit
  ];

I tried to rewrite it as follows, but that tries to compile X
dependencies again:

  emacsPackagesNox = emacsPackagesNg.override (super: self: {
    emacs = emacs24-nox;
  });
  emacsNox = emacsPackagesNox.emacsWithPackages (epkgs: with epkgs; [
    bbdb
    magit
    paredit
  ]);

Any suggestions?

Thank you,

Tomas
