From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify "login with facebook" unresponsive
Date: Sat, 11 Mar 2023 01:00:56 +0000
Message-ID: <47885.c1464733915@nixpkgs.nixlore.dev>
In-Reply-To: <47885@nixpkgs.nixlore.dev>
References: <47885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47885#issuecomment-1464733915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journalctl` output:

```
firefox.desktop[61578]: XPCOMGlueLoad error for file /nix/store/m0g4ical3chazg00s7zps4lvgpwlay9n-firefox-110.0.1/lib/firefox/libxul.so:
firefox.desktop[61578]: /nix/store/2wk1cfl5dldiz19yvvkdgy9cywwff3iw-nss-3.79.4/lib/libssl3.so: version `NSS_3.80' not found (required by /nix/store/m0g4ical3chazg00s7zps4lvgpwlay9n-firefox-110.0.1/lib/firefox/libxul.so)
firefox.desktop[61578]: Couldn't load XPCOM.
```

EDIT: this fixed it:
```nix
nixpkgs.overlays = [(final: prev: {
  spotify = prev.spotify.override {
    nss = prev.nss_latest; # fixes spotify facebook login
  };
})];
```
