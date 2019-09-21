From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Sat, 21 Sep 2019 17:26:24 +0000
Message-ID: <69153.rc326867726@nixpkgs.nixlore.dev>
In-Reply-To: <69153.patch.d43ef23e6adf@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev> <69153.patch.d43ef23e6adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#discussion_r326867726
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21695,6 +21695,8 @@ in
>  
>    jormungandr = callPackage ../applications/blockchains/jormungandr { };
>  
> +  ledgeragent = callPackage ../applications/misc/ledgeragent { };

```suggestion
  ledgeragent = with python3Packages; toPythonApplication ledgeragent;
```

This preferred over adding extra files in the nixpkgs tree.
See other examples in `all-packages.nix`
