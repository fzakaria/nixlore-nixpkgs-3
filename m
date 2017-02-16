From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim_configurable: support managing plugins in "vim packages"
Date: Thu, 16 Feb 2017 21:50:55 +0000
Message-ID: <22776.c280472828@nixpkgs.nixlore.dev>
In-Reply-To: <22776@nixpkgs.nixlore.dev>
References: <22776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776#issuecomment-280472828
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me, I'll try to explain myself clearly.

Currently my patch adds a `packPath` argument to `vimrcConfig`. Using that argument creates a nix package which contains a single _vim package_ named `nix`.

I asked two questions.

---
First, should the API expose or hide the name of the _vim package_?

Currently it's hidden:
```
vimrcConfig.packPath.start = [ vimplugin1 vimplugin2 ];
```

By exposing it, users would be able to create _multiple vim packages_, but they would _have to name all of them_:
```
vimrcConfig.packPath.vimPackage1.start = [ vimPlugin1 ];
vimrcConfig.packPath.vimPackage2.start = [ vimPlugin2 ];
```

---
Second, should the argument name be `package` or `packages`, instead of `packPath`?

```
vimrcConfig.package.start = myVimPlugins;
# OR
vimrcConfig.packages.vimPackage1.start = myVimPlugins;
```
