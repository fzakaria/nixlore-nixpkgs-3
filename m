From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygtk: cannot import gtk
Date: Tue, 17 Dec 2019 20:05:34 +0000
Message-ID: <75820.c566727307@nixpkgs.nixlore.dev>
In-Reply-To: <75820@nixpkgs.nixlore.dev>
References: <75820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75820#issuecomment-566727307
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but it looks like python2.withPackages works here:

```
$ nix-shell -p '(python2.withPackages (pkg: [ pkg.pygtk ]))' --run python2
```
