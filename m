From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Tue, 26 May 2020 20:48:21 +0000
Message-ID: <23910.c634270758@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-634270758
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Valodim - I'm not sure exactly how it is supposed to work, but for some reason the licenses are successfully accepted for me if I do `config.android_sdk.accept_license = true;` and use `androidenv.buildApp`. Now it doesn't work if I merely depend on the sdk, I actually have to use the androidenv.buildApp. I don't use ant to build my app, so I can't actually build my app this way, but by making the androidenv.buildApp package and then invoking nix-shell, I end up in a shell where the licenses are accepted and the tools work.
> 
> In order to get some of the newer platform version 29 / JetPack stuff to work with the new aapt2, I've additionally had to build a FHSUserEnv so the new aapt2 downloaded through google's maven can run unpatched. This might be a bit of overkill for you (and I'm sure this could be made way better) but here's the default.nix that I'm using to build my current app (and note that I just use with nix-shell and call gradlew manually)
> 
> https://github.com/Limvot/slate/blob/ebc51922db33ee79c5848fb56ecbebd0ac76400e/default.nix

@Limvot thank you for this description. the first part about the `android_sdk.accept_license = true;` only being valid if you build your app with the SDK `androidenv.buildApp` is particularly telling to [why I wasnt able to get it working with flutter](https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-615344955).
