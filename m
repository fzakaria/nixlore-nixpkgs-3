From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Thu, 08 Jun 2017 12:44:34 +0000
Message-ID: <23910.c307091963@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-307091963
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same problem trying to build a react-native project on NixOS. In an imperative world, we could just run this:

```
yes | $ANDROID_HOME/tools/bin/sdkmanager "platforms;android-25"
```

However, this fails because `/nix/store` is not writable

I have read elsewhere, that the ANDROID_HOME should be set to a directory in $HOME to allow the SDK to manage its software on its own, but I'm not sure how to work with that setup exactly.
