From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Fri, 07 Jun 2019 15:27:34 +0000
Message-ID: <42163.c499929942@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-499929942
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz: I can confirm that I still have problems booting my system when kernel crypto is enabled. I put this in my configuration.nix, in an updated unstable NixOS:

```nix
  nixpkgs.config.packageOverrides = super: {
    cryptsetup = (super.cryptsetup.overrideAttrs (old: rec {configureFlags = [
      "--enable-cryptsetup-reencrypt"
      "--with-crypto_backend=openssl"
      # "--disable-kernel_crypto"
    ];}));
  };
```

With this configuration, my system boots. If I uncomment the `"--disable-kernel_crypto"` line, it doesn't because it fails to unencrypt my root partition.

I'm using LVM inside a LUKS2 partition.
