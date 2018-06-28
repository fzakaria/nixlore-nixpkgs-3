From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop: Init at 1.12.1
Date: Thu, 28 Jun 2018 20:28:57 +0000
Message-ID: <42740.rc198975164@nixpkgs.nixlore.dev>
In-Reply-To: <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
References: <42740@nixpkgs.nixlore.dev> <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42740#discussion_r198975164
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, unzip, dataPath ? "/etc/rainloop",
> +  edition ? "", hash ? "bf558752ce5035dc036702878f453fa4ba3da68c25e77271a079ac285d8acf76" }: stdenv.mkDerivation rec {

I don't think we need to expose `edition` or `hash`.

It is easy to enough to override them with:
```
rainloop.overrideAttrs (old: {
  src = fetchurl {
    url = "https://github.com/RainLoop/rainloop-webmail/releases/download/v${version}/rainloop-professional${version}.zip";
    sha256 = "<new-hash>";
  };
})
```
