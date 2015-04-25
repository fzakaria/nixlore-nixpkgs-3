From: "astahfrom" <astahfrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texLiveCore fails to install on Mac OS X
Date: Sat, 25 Apr 2015 20:17:25 +0000
Message-ID: <7571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7571
X-GitHub-Login: astahfrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running Nix on OS X as instructed [here](https://nixos.org/wiki/Nix_on_OS_X) with nixpkgs from the master branch.
When trying to install TexLive with the following in `.nixpkgs/config.nix`

```
{
  packageOverrides = super: let self = super.pkgs; in {
    myTexLive = with self; texLiveAggregationFun {
      paths = [ texLive ];
    };
  };
}
```

it fails to install Web2C with the error [in this gist](https://gist.github.com/andreasfrom/ea6a7deda0a8b6ddbce5).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7571
