From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Sun, 10 Jun 2018 19:53:42 +0000
Message-ID: <41785.c396077117@nixpkgs.nixlore.dev>
In-Reply-To: <41785@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#issuecomment-396077117
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchShebangs` think the file is fine as it is.

```nix
  postPatch = ''
    head -n 1 /build/source/meson/post_install.py
    patchShebangs /build/source/meson/post_install.py
    head -n 1 /build/source/meson/post_install.py
  '';
```
prints this as part of the output

```
#!/usr/bin/env python3
patching script interpreter paths in /build/source/meson/post_install.py
#!/usr/bin/env python3
```

so I'll dig around a bit more
