From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: add-ons disabled on start
Date: Tue, 03 Nov 2020 11:18:28 +0000
Message-ID: <83096.c721055547@nixpkgs.nixlore.dev>
In-Reply-To: <83096@nixpkgs.nixlore.dev>
References: <83096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83096#issuecomment-721055547
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

potentially related upstream issue: https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/40208

**edit**: actually its probably not related

What worked for me is manually copying the `noscript` extension from the nix store to the profile directory:
```sh
cp $(nix eval --raw nixpkgs#tor-browser-bundle-bin)/share/tor-browser/browser/extensions/  \
  ~/.local/share/tor-browser/TorBrowser/Data/Browser/profile.default/extensions/
```
maybe this can be added to `buildCommand` in derivation?

The tor-browser 10.* is based on a new `esr` release of firefox, right? Then this may be because firefox stopped sideloading extensions from the installation directory (https://blog.mozilla.org/addons/2020/03/10/support-for-extension-sideloading-has-ended/, https://blog.mozilla.org/addons/2019/10/31/firefox-to-discontinue-sideloaded-extensions/).

Another option may be to use https://github.com/mozilla/policy-templates#extensionsettings
