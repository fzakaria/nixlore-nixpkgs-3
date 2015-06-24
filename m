From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Wed, 24 Jun 2015 08:01:27 +0000
Message-ID: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to watch Netflix with Chromium and got this error:

![netflix](https://cloud.githubusercontent.com/assets/10110/8325007/fd5cb276-1a12-11e5-9a15-e7cdf08eb942.png)

I saw in pkgs/applications/networking/browsers/chromium/plugins.nix an option `enableWideVine` exists, which I did like this in my configuration.nix:

```
  nixpkgs.config = {
    chromium = {
      enablePepperFlash = true;
      enablePepperPDF = true;
      enableWideVine = true;
    };
  };
```

After doing `nixos-rebuild switch` I see that a directory ending in `chromium-binary-plugins-widevine` exists.  Even after restarting the browser, this same error still shows up.  I was running chromiumBeta and I even downgraded to the regular stable chromium package and still no luck.

I'm running an up-to-date NixOS unstable channel.

How can I help debug this?  I'm Nafai on #nixos.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8479
