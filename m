From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.2.6 -> 0.4.0
Date: Mon, 16 Sep 2019 04:59:04 +0000
Message-ID: <68478.rc324510380@nixpkgs.nixlore.dev>
In-Reply-To: <68478.rc324509535@nixpkgs.nixlore.dev>
References: <68478@nixpkgs.nixlore.dev> <68478.rc324509535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68478#discussion_r324510380
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
> @@ -1,27 +1,24 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ setuptools_scm ];
>  
>    checkInputs = [ pytest pytest-flake8 ];
>  
> -  propagatedBuildInputs = [ entrypoints ] ++ stdenv.lib.optional stdenv.isLinux secretstorage;
> +  propagatedBuildInputs = [ dbus-python entrypoints ] ++ stdenv.lib.optional stdenv.isLinux secretstorage;

Without ```dbus-python```, keyring is not able to talk to ```kwallet```. From the README:
```
These recommended keyring backends are supported by the Python keyring lib:

macOS Keychain
Freedesktop Secret Service supports many DE including GNOME (requires secretstorage)
KDE4 & KDE5 KWallet (requires dbus)
Windows Credential Locker
```

And while it's not common, it is possible to run dbus on Mac which is why we don't restrict it to ```stdenv.isLinux```.
