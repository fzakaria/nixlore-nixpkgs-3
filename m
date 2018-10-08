From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsecurelock: add extra derivation parameter and NixOS module
Date: Mon, 08 Oct 2018 06:20:20 +0000
Message-ID: <47263.c427731160@nixpkgs.nixlore.dev>
In-Reply-To: <47263@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263#issuecomment-427731160
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after some digging, it turns out that `xsecurelock` will actually happily run screensavers with an absolute path, contrary to what the documentation says. As such, this PR isn't required and I'm going to close it. If anyone else is interested, I added something like this to my `configuration.nix`:

```nix
xsecurelock_saver_image = pkgs.writeScriptBin "saver_image" ''
  #!${pkgs.stdenv.shell}

  # Blank the screen if we don't have an image file.
  if [ -z "$XSECURELOCK_IMAGE_FILE" ]; then
    exec ${pkgs.xsecurelock}/libexec/xsecurelock/saver_blank
  fi

  # Otherwise, draw onto the given window.
  ${pkgs.xloadimage}/bin/xloadimage \
    -fullscreen \
    -windowid $XSCREENSAVER_WINDOW \
    $XSECURELOCK_IMAGE_FILE                                        

  # This will get killed by xsecurelock, so just wait forever.
  exec sleep 86400
'';
```
