From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: 0.18.1 -> 0.19.0, add darwin support
Date: Sun, 20 Dec 2026 17:54:21 +0000
Message-ID: <605133.rc4994249464@nixpkgs.nixlore.dev>
In-Reply-To: <605133.patch.05fdbd0b11a2@nixpkgs.nixlore.dev>
References: <605133@nixpkgs.nixlore.dev> <605133.patch.05fdbd0b11a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605133#discussion_r4994249464
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220175421.k0MjIDpgew8TF2RhbwjCm17TMq1fQ2z0dLCZ4hmvOhU@z>

> diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
> @@ -53,7 +53,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      pyqt6
>      pyyaml
>      qasync
> -  ];
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    pyobjc-framework-CoreBluetooth
> +    pyobjc-framework-ApplicationServices
> +  ]);

Just apply nixfmt and it's good to go:

```suggestion
  dependencies =
    with python3Packages;
    (
      [
        aiocmd
        aiohttp
        dbus-next
        pillow
        psutil
        pynput
        pyqt6
        pyyaml
        qasync
      ]
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
        pyobjc-framework-CoreBluetooth
        pyobjc-framework-ApplicationServices
      ]
    );
```
