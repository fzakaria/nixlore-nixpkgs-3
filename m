From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Mon, 30 Dec 2019 17:46:57 +0000
Message-ID: <76578.c569746222@nixpkgs.nixlore.dev>
In-Reply-To: <76578@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#issuecomment-569746222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at the expression: the standard pattern for that seems to be sth. like this:

``` nix
{
    wireguard = if stdenv.lib.versionOlder kernel.version "5.6" then callPackage ../os-specific/linux/wireguard { } else null;
}
```
