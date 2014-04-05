From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Sat, 05 Apr 2014 11:00:47 +0000
Message-ID: <2015.c39634915@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39634915
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this fixes it:

```
$ export GIO_EXTRA_MODULES=$(nix-build -A gnome3.dconf)/lib/gio/modules
$ virt-manager
```

Hm, is that something we should put in the virt-manager wrapper, or should it be handled in "NixOS" (modules/environment/configuration)?

`git grep GIO_EXTRA_MODULES` indicates that several packages already to `--prefix GIO_EXTRA_MODULES [...]`.

I guess I'm leaning towards putting it in the wrapper, but I'd like to hear others opinions on this.
