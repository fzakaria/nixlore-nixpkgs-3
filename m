From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Tue, 18 Sep 2018 17:36:32 +0000
Message-ID: <46846.c422482248@nixpkgs.nixlore.dev>
In-Reply-To: <46846@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#issuecomment-422482248
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently builds but I am running into a QT error when trying to run the binary.

```
/nix/store/2xgw34ydjhkdhq18wd448qprm4j6nwrf-ovito-3.0.0/bin $ ./ovito
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

aborted (core dumped)
```

I have seen similar errors. Is this how the fix is done?

```
  postFixup = ''
     wrapProgram $out/bin/ovito \
         --prefix QT_PLUGIN_PATH : "${pkgs.qt5.qtbase}/${pkgs.qt5.qtbase.qtPluginPrefix}"
  '';
```

Any help would be much appreciated!
