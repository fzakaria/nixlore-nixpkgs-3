From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE / KOrganizer Dependencies Missing
Date: Wed, 01 Mar 2023 15:37:41 +0000
Message-ID: <38887.c1450355870@nixpkgs.nixlore.dev>
In-Reply-To: <38887@nixpkgs.nixlore.dev>
References: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-1450355870
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a user error on my side.

For me, to make kaddressbook work, what did it was to have
```
kaddressbook
plasma5Packages.akonadi
plasma5Packages.kdepim-runtime
```
in my config.

You may want to try with adding kdepim-runtime and then restart akonadi `akonadictl restart` and also restart the client that you want to use.

EDIT: I guess it would be better to have `plasma5Packages.akonadi` and `plasma5Packages.kdepim-runtime` as dependencies of kaddressbook
