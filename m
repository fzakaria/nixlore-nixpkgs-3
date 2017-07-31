From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Mon, 31 Jul 2017 14:42:50 +0000
Message-ID: <27759.c319088088@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-319088088
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming can you try
```
packageOverrides = super: {
  tor-browser-bundle-bin = super.tor-browser-bundle-bin.override {
    extraPrefs = ''
      lockPref("browser.tabs.remote.autostart", false);
      lockPref("browser.tabs.remote.autostart.2", false);
    '';
  };
}
```
per the fix suggested by @NeQuissimus ?
