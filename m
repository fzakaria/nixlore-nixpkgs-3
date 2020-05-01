From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Fri, 01 May 2020 18:09:44 +0000
Message-ID: <49630.c622498732@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-622498732
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this working without making explicit changes to the firewall. I enabled Avahi:

```nix
{
  services.avahi.enable = true;
}
```

And then made sure that `chrome://flags/#load-media-router-component-extension` was enabled. You can obviously do this within the browser, but I prefer to do it the declarative & reproducible way:

```nix
{
  environment.systemPackages = with pkgs; [
    (chromium.override {
      commandLineArgs = "--load-media-router-component-extension=1";
    })
  ];
}
```

NOTE: this led to quite a long `nixos-rebuild` so I'm wondering if it caused recompilation of chromium. From the [derivation](https://github.com/NixOS/nixpkgs/blob/267eefcdb7e1ee2b0c8e1714b29125517474f54f/pkgs/applications/networking/browsers/chromium/default.nix#L165) it doesn't look like it should, but just as fair warning.
