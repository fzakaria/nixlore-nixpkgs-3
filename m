From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common-updater: add update script to all-packages
Date: Wed, 15 Apr 2020 15:50:43 +0000
Message-ID: <85304.c614121523@nixpkgs.nixlore.dev>
In-Reply-To: <85304@nixpkgs.nixlore.dev>
References: <85304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85304#issuecomment-614121523
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just use `common-updater-scripts`?

`common-updater-script` is lower level. It does not help looking for newer versions at upstream. The new version should be passed as a command line argument.

`update-script.nix` is capable of searching for available versions upstream. Internally it calls `common-updater-script`, though.

It can be used in a derivation like this:

``` nix
  passthru.updateScript = pkgs.updateScript {
    inherit pname version;
    attrPath = "xfce.${pname}";
    versionLister = xfce.archiveLister category pname;
  };
```

``` nix
  passthru.updateScript = pkgs.updateScript {
    inherit pname version;
    attrPath = "xfce.thunar-dropbox-plugin";
    versionLister = xfce.gitLister src.meta.homepage;
  };
```

``` nix
  passthru.updateScript = pkgs.updateScript {
    inherit pname version;
    versionLister = "${pkgs.common-updater-scripts}/bin/list-git-tags ${sr.meta.homepage}";
    odd-unstable = true;
  };
```
