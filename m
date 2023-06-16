From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Fri, 16 Jun 2023 13:37:19 +0000
Message-ID: <72220.c1594690362@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-1594690362
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has someone found a clean "official" solution for solving this (since `$GRADLE_OPTS` isn't working anymore)?

FWIW, I'm currently wrapping `gradle` in a shell script like this:

```nix
with pkgs; (writeShellScriptBin "gradle" "${gradle}/bin/gradle -Dorg.gradle.project.android.aapt2FromMavenOverride=${android-sdk}/share/android-sdk/build-tools/33.0.2/aapt2 \"$@\"")
```
