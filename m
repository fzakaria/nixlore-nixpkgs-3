From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Independent applications actually conflict
Date: Tue, 14 Apr 2015 17:01:52 +0000
Message-ID: <7325.c92981642@nixpkgs.nixlore.dev>
In-Reply-To: <7325@nixpkgs.nixlore.dev>
References: <7325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7325#issuecomment-92981642
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @lethalman. This concerns the gschemas handling: the hook in glib tries to make packages install the gschemas in a different location to avoid this, in particular, it sets

``` bash
installFlagsArray+=("gsettingsschemadir=$out/share/gsettings-schemas/$name/glib-2.0/schemas/")
```

For some reason it seems to fail for meld and virt-manager.
