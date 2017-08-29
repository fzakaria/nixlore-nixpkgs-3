From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Tue, 29 Aug 2017 08:23:24 +0000
Message-ID: <28468.c325591079@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-325591079
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, in my configuration.nix I have:

```
environment.systemPackages = with pkgs.emacs25PackagesNg; [
melpaPackages.pdf-tools 
# other packages
];
```

and in init.el
```

(use-package pdf-tools :defer t
  :mode "\\.pdf$"
  :config (pdf-tools-install))
```
