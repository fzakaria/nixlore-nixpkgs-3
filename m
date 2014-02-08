From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of fetchurl_gnome
Date: Sat, 08 Feb 2014 13:59:59 +0000
Message-ID: <1707.c34544535@nixpkgs.nixlore.dev>
In-Reply-To: <1707@nixpkgs.nixlore.dev>
References: <1707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1707#issuecomment-34544535
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It complicates expressions for almost no gain over `mirror://`, actually I don't see what it really improves.

```
  name = src.pkgname;

  src = fetchurl_gnome {
    project = "libbonoboui";
    major = "2"; minor = "24"; patchlevel = "5";
    sha256 = "1kbgqh7bw0fdx4f1a1aqwpff7gp5mwhbaz60c6c98bc4djng5dgs";
  };
```

vs.

```
  name = "libbonoboui-${minVer}.5";
  minVer = "2.24";

  src = fetchurl {
    url = "mirror://gnome/sources/libbonoboui/${minVer}/${name}.tar.xz";
    sha256 = "1kbgqh7bw0fdx4f1a1aqwpff7gp5mwhbaz60c6c98bc4djng5dgs";
  };
```
