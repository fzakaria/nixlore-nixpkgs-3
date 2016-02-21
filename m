From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 04:59:14 +0000
Message-ID: <13134.c186745344@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186745344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, with:

```
buildEnv = {
  name = "e";
  paths = [ keepassx shared_mime_info ];
};
```

I get:

```
$ tree result
result
├── bin
│   ├── keepassx -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/bin/keepassx
│   └── update-mime-database -> /nix/store/w34qvvhbmkmlcsd80n8axp6dg2dpyvci-shared-mime-info-1.5/bin/update-mime-database
└── share
    ├── applications -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/applications
    ├── keepassx -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/keepassx
    ├── locale -> /nix/store/w34qvvhbmkmlcsd80n8axp6dg2dpyvci-shared-mime-info-1.5/share/locale
    ├── man -> /nix/store/w34qvvhbmkmlcsd80n8axp6dg2dpyvci-shared-mime-info-1.5/share/man
    ├── mime
    │   └── packages
    │       ├── freedesktop.org.xml -> /nix/store/w34qvvhbmkmlcsd80n8axp6dg2dpyvci-shared-mime-info-1.5/share/mime/packages/freedesktop.org.xml
    │       └── keepassx.xml -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/mime/packages/keepassx.xml
    ├── mimelnk -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/mimelnk
    ├── pixmaps -> /nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/pixmaps
    └── pkgconfig -> /nix/store/w34qvvhbmkmlcsd80n8axp6dg2dpyvci-shared-mime-info-1.5/share/pkgconfig

```

Other files under the mime directory of `shared-mime-info` are missing.
