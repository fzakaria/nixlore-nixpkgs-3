From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Mon, 27 Feb 2017 05:57:51 +0000
Message-ID: <23227.c282634948@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#issuecomment-282634948
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I tried Filebeat, this compiled and was runnable:
```
{ fetchurl, buildGoPackage }:

buildGoPackage rec {
  name = "filebeat-${version}";
  goPackagePath = "github.com/elastic/beats";
  version = "5.1.2";
  src = fetchurl {
    url = "https://${goPackagePath}/archive/v${version}.tar.gz";
    sha256 = "1ki37sm6yj7m1ixfsb37128wagfymhh9hz61pc72j0kbpvw59mbw";
  };

  subPackages = [ "filebeat" ];
}
```
Unfortunately it propagates src into derivation, so requires polishing.
