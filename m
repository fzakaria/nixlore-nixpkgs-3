From: "volcan01010" <volcan01010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Wed, 30 Oct 2024 17:41:25 +0000
Message-ID: <59842.c2447912412@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-2447912412
X-GitHub-Login: volcan01010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experimenting with DevBox as a way to install Nix versions of QGIS.  I have hit the same problem, this time with a plugin that uses the `exifread` library, which is distributed by default by the Windows OSGEO4W installer.

The DevBox config is different to full Nix.  I have tried this:

```json
{
  "$schema": "https://raw.githubusercontent.com/jetify-com/devbox/0.13.6/.schema/devbox.schema.json",
  "packages": [
    "qgis-ltr@3.34.10",
    "python311Packages.pip@latest",
    "python311Packages.exifread@latest"
  ],
  "shell": {
    "init_hook": [
      "echo 'Welcome to devbox!' > /dev/null"
    ],
    "scripts": {
      "test": [
        "echo \"Error: no test specified\" && exit 1"
      ]
    }
  }
}
```

In this case, QGIS has supplied a Python of its own (3.11.9).  This is different to the Python on the devbox shell, which is 3.11.10.  The shell version can see `exifread`, but the QGIS one can't see either `pip` or `exifread`.

Does anyone know how to apply this config on devbox?

(I appreciate that this is the nixpkgs repository, and not devbox, but this is the only place that I have seen QGIS packaging for NIX described).
