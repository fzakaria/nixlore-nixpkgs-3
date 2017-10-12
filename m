From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't overrideDerivation on systemd
Date: Thu, 12 Oct 2017 21:15:41 +0000
Message-ID: <30353.c336272795@nixpkgs.nixlore.dev>
In-Reply-To: <30353@nixpkgs.nixlore.dev>
References: <30353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30353#issuecomment-336272795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Not sure I understand, with other packages I can do

```
{
  nixpkgs.config.packageOverrides = {
    systemd = pkgs.lib.overrideDerivation pkgs.mypackage (oldAttrs: rec {
      patches = [ ... ];
    });
  };
}
```

and it works perfectly file, because usually those attrs are just added to your derivation, right? And using `{ }` should have the original one unchanged, correct?
