From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus Doesn't Work with Gnome
Date: Fri, 05 Aug 2016 11:53:57 +0000
Message-ID: <17277.c237831848@nixpkgs.nixlore.dev>
In-Reply-To: <17277@nixpkgs.nixlore.dev>
References: <17277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17277#issuecomment-237831848
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kintaro I added a PR (#17532) that should fix the issue.

The reason is that gnome3 module install `pkgs.ibus` in path and this conflicts with the `ibus-with-plugins` package installed by the ibus module.

Until the PR is merged a workaround is to run `ibus-setup` from `ibus-with-plugins` package.
It is possible with some shell-fu:

```
$ $(nixos-option i18n.inputMethod.package | sed -n 2p | sed 's/"//g')/bin/ibus-setup
```
