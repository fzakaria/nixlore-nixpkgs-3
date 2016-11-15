From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: fix geolocation feature
Date: Tue, 15 Nov 2016 12:51:15 +0000
Message-ID: <20425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20425
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some websites ask the user if they wish to be geolocated. This feature isn't currently working in firefox because of the way it is packaged in NixOS.

Firefox performs geolocation with the value from geo.wifi.uri (see in about:config), which is set by default to `https://www.googleapis.com/geolocation/v1/geolocate?key=%GOOGLE_API_KEY%`. The google api key must be set at compile time in order for geolocation to work (it defaults to no-google-api-key).

This commit adds the key from Ubuntu sources (apt-get source firefox), after that it works. I don't know if we can simply copy the key from another distro, and if it's supposed to be updated. Poking around reveals that there are other keys which aren't set : 

```
#define MOZ_MOZILLA_API_KEY no-mozilla-api-key
#define MOZ_GOOGLE_API_KEY no-google-api-key
#define MOZ_GOOGLE_OAUTH_API_KEY no-google-oauth-api-key
#define MOZ_GOOGLE_OAUTH_API_CLIENTID no-google-oauth-api-clientid
#define MOZ_BING_API_KEY no-bing-api-key
#define MOZ_BING_API_CLIENTID no-bing-api-clientid
```

I don't know what the other keys are used for.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


Firefox uses a google API to perform geolocation. This API requires a
key which must be given at build time. This commit adds the key from
Ubuntu's firefox sources.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20425
base-commit: 1958f07c63ab0e51ee81cbaec2678e617c8ebfab
