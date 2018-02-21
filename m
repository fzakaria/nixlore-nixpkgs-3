From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 14:19:04 +0000
Message-ID: <35258.c367340419@nixpkgs.nixlore.dev>
In-Reply-To: <35258@nixpkgs.nixlore.dev>
References: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258#issuecomment-367340419
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you want [`packageOverrides`](https://nixos.org/nixos/manual/#sec-customising-packages)

```nix
nixpkgs.config = {
  packageOverrides = super: {
    mplayer = super.mplayer.override {
      pulseSupport = true;
    };
  };
};
```

or [overlays](https://github.com/NixOS/nixpkgs/blob/1e94ef5af39be1e2d1fa98779fd1b8657eaf84e3/doc/overlays.xml#L87-L132).
