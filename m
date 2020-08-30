From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Sun, 30 Aug 2020 08:27:57 +0000
Message-ID: <17411.c683392190@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-683392190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the airscan backend my self and I've just verified it works a few days ago. @tex look at this:

https://github.com/NixOS/nixpkgs/blob/ddb59ca5ccfefd97920db682e165d0e3f226b2ec/pkgs/applications/graphics/sane/config.nix#L7-L28

If a sane backend package has a either of the common files (see lines 16-17):

- `$out/etc/sane.d/dll.conf`
- `$out/etc/sane.d/net.conf`
- `$out/etc/sane.d/saned.conf`

Their contents are merged by this derivation, and then, after a rebuild (and a logout-login) `SANE_CONFIG_DIR` should point to a derivation with this backend available, both thanks to the configs symlinked and the shared object libraries symlinked to `$SANE_CONFIG_DIR/lib`.

For `sane-airscan`, there's supposed to be `$SANE_CONFIG_DIR/airscan.conf` and `$SANE_CONFIG_DIR/dll.conf` which should contain at the end of it the lines:

```
# sane-dll entry for sane-airscan
airscan
```

Concatenated by the derivation's `installPhase`.

If you do not see this evidence that `sane-airscan` is configured, then there's something wrong with the way you use (or not use) the NixOS option `hardware.sane.backends`.

If you do see this evidence for airscan "installed" in `$SANE_CONFIG_DIR`, and you still don't see your airscan compatible scanner, then perhaps you are missing some avahi related settings. These work for me:

```
    services.avahi.enable = true;
    services.avahi.nssmdns = true;
    services.avahi.reflector = true;
```
