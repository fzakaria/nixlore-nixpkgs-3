From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 08:56:58 +0000
Message-ID: <75138.r328546330@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#pullrequestreview-328546330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you style your expressions like in?
* https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887

Most notably, 
```
{ fetchFromGitHub
, something
, etc
}:
```

and arrays with one item per line.

For the python library, you have hardcoded binaries you have to patch
* https://github.com/linuxmint/python-xapp/blob/master/xapp/os.py#L75
See examples in `gnome-3` packaging using `fix-paths.patch` and `substituteAll`.

In this particular case it's trying to access some optional binaries.
I recommend only patching the code for polkit, as you could easily control that configuration within the cinnamon module. (and it would be preferred).

It also seems to not be patched properly by python setup hooks, and even has an FHS shebang in one file. Will look into that later.
