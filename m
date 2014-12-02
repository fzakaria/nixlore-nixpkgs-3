From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tested job does not evaluate
Date: Tue, 02 Dec 2014 10:54:45 +0000
Message-ID: <5198.c65213358@nixpkgs.nixlore.dev>
In-Reply-To: <5198@nixpkgs.nixlore.dev>
References: <5198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5198#issuecomment-65213358
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple fix is to move the default into config, e.g.

```
config = mkIf cfg.enable {
  blabla.package = mkDefault pkgs.bosun;
};
```

since these are not rendered in the manual.
