From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xoj mime-type does not get installed, when installing xournal via nix-env.
Date: Thu, 09 Nov 2017 22:44:57 +0000
Message-ID: <31328.c343316674@nixpkgs.nixlore.dev>
In-Reply-To: <31328@nixpkgs.nixlore.dev>
References: <31328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31328#issuecomment-343316674
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Are you sure it's not being installed?

The location after ```nix-env -iA``` should be in ```~/.nix-profile/share/mime/packages```. This works for me at least. You might be getting confused by some of the symlinks.

Now for your DE to actually recognize it might be a little more difficult... You probably would would have to generate the database yourself with something like:

```
XDG_DATA_DIRS=~/.nix-profile/share/mime update-mime-database -V ~/.nix-profile/share/mime
```

That's probably not going to work out of the box but with something like ```buildEnv``` it's definitely possible. Anyway this is something that NixUP(#9250) will hopefully fix eventually.
