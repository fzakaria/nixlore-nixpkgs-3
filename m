From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 17 Sep 2017 11:20:04 +0000
Message-ID: <29290.c330036892@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-330036892
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't be an issue with a gnome extension if it still freezes with just a plain x session, so the following:

``` nix
{
  services.xserver = {
    enable = true;
    layout = "us";
  };
}
```

The above should start a plain x session and open an xterm window in it. If this fails, we can probably rule out both xmonad and gnome. But yeah again, I'm assuming you've already tried this and seen that it still freezes as you said before? :confused: Oh yeah and also, you're running `nixos-rebuild` each time after changing the configuration.nix yeah? (Not to come across as patronizing or anything, just making sure.)
