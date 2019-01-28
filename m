From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 15:40:32 +0000
Message-ID: <54817.rc251468731@nixpkgs.nixlore.dev>
In-Reply-To: <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
References: <54817@nixpkgs.nixlore.dev> <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817#discussion_r251468731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -31,37 +38,37 @@ buildPythonApplication rec {
> [...]
> -  ] ++ optionals enableE2E [ pycrypto python-gnupg ]
> -    ++ optional enableRST docutils
> -    ++ optionals enableOmemoPluginDependencies [ python-axolotl qrcode ]
> +    nbxmpp pyasn1 pygobject3 dbus-python pillow cssutils precis-i18n keyring
> +  ] ++ lib.optionals enableE2E [ pycrypto python-gnupg ]
> +    ++ lib.optional enableRST docutils
> +    ++ lib.optionals enableOmemoPluginDependencies [ python-axolotl qrcode ]
>      ++ extraPythonPackages pythonPackages;

```suggestion
    ++ extraPythonPackages python3.pkgs;
```
