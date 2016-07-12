From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Tue, 12 Jul 2016 15:18:39 +0000
Message-ID: <8650.c232081311@nixpkgs.nixlore.dev>
In-Reply-To: <8650@nixpkgs.nixlore.dev>
References: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-232081311
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radivarig You can't use the 'android' tool from `androidenv.androidsdk` to install any plugins, as packages deployed by the Nix package manager are stored in a read-only Nix store. Instead, you should deploy the plugins with the Nix package manager as well.

The `androidenv` attribute set contains a number of predefined compositions. For example, the following would deploy everything you would typically need for development for Android 6.0:
```
$ nix-env -f '<nixpkgs>' -iA androidenv.androidsdk_6_0
```
You can also configure the plugins yourself:
``` nix
with import <nixpkgs> {};

androidenv.androidsdk {
  platformVersions = [ "23" ]; # Anything between 2 - 23
  abiVersions = [ "armeabi-v7a" ]; # Also possible: x86, mips, x86_64
  useGoogleAPIs = true;
  useExtraSupportLibs = true;
  useGooglePlayServices = true;
}
```
and install the above SDK composition, by running:
```
$ nix-env -i $(nix-build myandroidsdk.nix)
```
