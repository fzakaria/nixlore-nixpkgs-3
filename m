From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hidapi: enable on darwin
Date: Sun, 23 Jun 2019 20:44:07 +0000
Message-ID: <63695.c504785418@nixpkgs.nixlore.dev>
In-Reply-To: <63695@nixpkgs.nixlore.dev>
References: <63695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63695#issuecomment-504785418
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, causing linux rebuilds presumably because of the `propagatedBuildInputs` list getting reordered. Does it make sense to shuffle that around to save some rebuilds?

```nix
{
  propagatedBuildInputs =
    stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ] ++
    stdenv.lib.optionals stdenv.isDarwin [ darwin.IOKit darwin.apple_sdk.frameworks.CoreFoundation ] ++
    [ cython ];
}
```

EDIT: applied, also is `++ etc` the preferred style or?
