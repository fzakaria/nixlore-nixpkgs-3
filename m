From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Fri, 08 Sep 2017 15:10:46 +0000
Message-ID: <29108.c328130287@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-328130287
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 This does not work. My current workaround is
```nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    slock = pkgs.lib.overrideDerivation pkgs.slock (attrs: {
      patchPhase = attrs.patchPhase + " && patch < " + ./patch.diff;
    });
  };
}
```
Not really a nice solution I think..
