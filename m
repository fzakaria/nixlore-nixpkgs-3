From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yed` fails on 19.09 on some platforms
Date: Fri, 01 Nov 2019 18:24:48 +0000
Message-ID: <72431.c548898718@nixpkgs.nixlore.dev>
In-Reply-To: <72431@nixpkgs.nixlore.dev>
References: <72431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72431#issuecomment-548898718
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the version from 3.19.1 to 3.19.1.1 makes it work:
```
yed = pkgs.yed.overrideAttrs (attrs: rec {
  version = "3.19.1.1"; # works where "3.19.1" does not
  src = pkgs.fetchzip {
    url = "https://www.yworks.com/resources/yed/demo/${attrs.pname}-${version}.zip";
    sha256 = "0px88rc1slf7n1n8lpk56hf29ppbnnd4lrqfyggihcr0pxmw157c";
  };
});
```
