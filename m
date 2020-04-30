From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup-generator no longer working
Date: Thu, 30 Apr 2020 15:22:48 +0000
Message-ID: <75540.c621923324@nixpkgs.nixlore.dev>
In-Reply-To: <75540@nixpkgs.nixlore.dev>
References: <75540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75540#issuecomment-621923324
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaron-williamson @rycee I updated #66856. Can you give this a try?

You should be able to test this simply by passing

```
systemd.package = (pkgs.callPackage ../../nixpkgs-customcheckout/pkgs/os-specific/linux/systemd { utillinux = pkgs.utillinuxMinimal; });
```

in your NixOS configuration. There'd no more cryptsetup-specific systemd, but once merged, the default systemd should have all the cryptsetup support and generators enabled.
