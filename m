From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi build fails
Date: Mon, 18 May 2020 12:30:02 +0000
Message-ID: <86770.c630150189@nixpkgs.nixlore.dev>
In-Reply-To: <86770@nixpkgs.nixlore.dev>
References: <86770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86770#issuecomment-630150189
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened up a PR (https://github.com/NixOS/nixpkgs/pull/87965), but for anyone that wishes to fix this locally, you can change:

```
environment.systemPackages = with pkgs; [
    ....
    kodi
    ....
];
```

to

```
environment.systemPackages = with pkgs; [
    ....
    (kodiPlain.override { libXext=xorg.libXext.dev; libXrandr=xorg.libXrandr.dev; })
    ....
];
```

Just be warned, this will build `kodi` locally.
