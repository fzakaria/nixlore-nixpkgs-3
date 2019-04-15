From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk3+ is getting build into minimal builds via udisk2?
Date: Mon, 15 Apr 2019 04:59:55 +0000
Message-ID: <59564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59564
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a small-as-possible (with minimal effort) VM image for hyperv.

When I do so, even with these options, I'm seeing the build include gtk3 via gnupg/pinentry/gcr. I've tried to stop this, but can't seem to help it. Is this is a bug?

```
config = {
   ...
    ## minimal
    environment.noXlibs = true;
    i18n.supportedLocales = [ (config.i18n.defaultLocale + "/UTF-8") ];
    documentation.enable = false;
    documentation.nixos.enable = false;
   ...
};
```

results in:
```
$ nix why-depends /nix/store/w1x0ijh5x3db769dcz4l4x1m6inqf5rv-nixos-system-vera-19.09.git.ba3c669 \
  /nix/store/j4ypphpkyxbch02lh57simkzwpll83h2-gtk+3-3.24.5

/nix/store/w1x0ijh5x3db769dcz4l4x1m6inqf5rv-nixos-system-vera-19.09.git.ba3c669
╚═══activate: …rapped..WRAPPER_PATH=/nix/store/hl2z0a05i8nn877famhhlfxg4691cmx6-system-path/bin:/nix/store/hl2z…
    => /nix/store/hl2z0a05i8nn877famhhlfxg4691cmx6-system-path
    ╚═══bin/udisksctl -> /nix/store/fmypwxzxbj67m38yrgjw1n8s7zbqkcfd-udisks-2.8.2/bin/udisksctl
        => /nix/store/fmypwxzxbj67m38yrgjw1n8s7zbqkcfd-udisks-2.8.2
        ╚═══libexec/udisks2/udisksd: …ysk-libgudev-232/lib:/nix/store/ayxhd71xmh7pkz7bjyfh9wgjff4a2wvd-libblockdev-2.20/lib:/nix/store…
            => /nix/store/ayxhd71xmh7pkz7bjyfh9wgjff4a2wvd-libblockdev-2.20
            ╚═══lib/libbd_crypto.so.2.0.0: …yvv4ga-nspr-4.20/lib:/nix/store/zi8kynggw4832n1lbp5jqdsmfpzicdqm-volume_key-0.3.11/lib:/nix/stor…
                => /nix/store/zi8kynggw4832n1lbp5jqdsmfpzicdqm-volume_key-0.3.11
                ╚═══bin/volume_key: …til-linux-2.33.1/lib:/nix/store/05g2jaxsjcngvgw4q202xr356hldg299-gpgme-1.12.0/lib:/nix/store/wvn…
                    => /nix/store/05g2jaxsjcngvgw4q202xr356hldg299-gpgme-1.12.0
                    ╚═══lib/libgpgme.so.11.21.0: …=%a..release_op_data./nix/store/iyh2hr69kpr9f2ihzxjqw2gr7wbzarvb-gnupg-2.2.15/bin....gpgme-walk_…
                        => /nix/store/iyh2hr69kpr9f2ihzxjqw2gr7wbzarvb-gnupg-2.2.15
                        ╚═══bin/dirmngr: …r/cache/gnupg......../nix/store/917n4q3mqikmnhjvpm3qm1nqxqcb8gys-pinentry-1.1.0/bin/pinentry.~/.…
                            => /nix/store/917n4q3mqikmnhjvpm3qm1nqxqcb8gys-pinentry-1.1.0
                            ╚═══bin/pinentry-gnome3: …mhx5f-gcr-3.28.1/lib:/nix/store/j4ypphpkyxbch02lh57simkzwpll83h2-gtk+3-3.24.5/lib:/nix/store/glf…
                                => /nix/store/j4ypphpkyxbch02lh57simkzwpll83h2-gtk+3-3.24.5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59564
