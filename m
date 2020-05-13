From: "dacevedo12" <dacevedo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Wed, 13 May 2020 21:59:40 +0000
Message-ID: <72220.c628268044@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-628268044
X-GitHub-Login: dacevedo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle gets the aapt2 binary from maven by default. That one wont work on nix so you need to specify the patched one from the androidenv sdk.

```
androidSdk = androidenv.androidPkgs_9_0.androidsdk;
```
Then on you project's gradle.properties (through env variables or appending via echo):
```
android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/28.0.3/aapt2
```

That worked for me on a pure shell without having to use buildFHSUserEnv
