From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: custom buildInputs not on PATH
Date: Mon, 31 Dec 2018 17:43:54 +0000
Message-ID: <41613.c450673484@nixpkgs.nixlore.dev>
In-Reply-To: <41613@nixpkgs.nixlore.dev>
References: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-450673484
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to add support for this to the vim infrastructure, but I feel like most of the time dependencies on CLI tools are soft dependencies. You can manually add them by adding lines like this to `customRC`:

```
let $PATH .= ':${pkgs.python3.pkgs.pyflakes}/bin:${pkgs.python3.pkgs.pylint}/bin'
```
