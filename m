From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outdated JRE
Date: Fri, 15 Jan 2016 06:11:22 +0000
Message-ID: <11353.c171880310@nixpkgs.nixlore.dev>
In-Reply-To: <11353@nixpkgs.nixlore.dev>
References: <11353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11353#issuecomment-171880310
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pitometsu adding this to your `configuration.nix` allows using newer version:

```
  nixpkgs.config.packageOverrides = pkgs: rec {
    jrePlugin = pkgs.oraclejre8;
  };
```
