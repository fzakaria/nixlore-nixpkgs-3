From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Wed, 27 Nov 2019 22:11:37 +0000
Message-ID: <74297.c559267844@nixpkgs.nixlore.dev>
In-Reply-To: <74297@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#issuecomment-559267844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already the case. The options `extraPrefs` and `extraPolicies` do exactly that. The other options are convenience features that I think are important to make visible and abstract away. Because otherwise nobody knows these options are available or how exactly to set them ( as often times you have to set multiple settings in userPref.json and in the enterprise Policy to have the desired effect)

I am still not convinced the package should expose convenience features. Could we have the low-level options and let the convenience be handled by external helpers? Something like this overlay:

```nix
(self: super: {
  firefoxCustomization.enableDarkDevTools = config: super.lib.recursiveUpdate config {
    lockPrefs = {
      "devtools.theme" = "dark";
    };
  };

  firefoxCustomization.disableManualExtensions = config: super.lib.recursiveUpdate config {
    policies = {
        ExtensionSettings = {
          "*" = {
            blocked_install_message = "You can't have manual extension mixed with nix extensions";
            installation_mode = "blocked";
          };
        };
    };
    lockPrefs = {
      "extensions.getAddons.showPane" = false;
      "extensions.htmlaboutaddons.recommendations.enabled" = false;
      "app.update.auto" = false;
    };
  };

  myFirefox = super.firefox.override {
    config = super.lib.pipe super.firefox.defaultConfig [
      self.firefoxCustomization.enableDarkDevTools
      self.firefoxCustomization.disableManualExtensions
    ];
  };
})
```
