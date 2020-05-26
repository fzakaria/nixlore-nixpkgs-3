From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 26 May 2020 20:54:24 +0000
Message-ID: <76420.c634273694@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-634273694
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know what format this "accepted license" thing is

@matthewbauer sorry for the late reply. As I mentioned yes it's read-only and flutter does want to write to that directory. the end result of `flutter doctor --android-licenses` is the `y/n` texts of the android sdk licenses you typically get when you run `sdkmanager --licenses`

This comment https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-633720185 has solved the mystery for me. `android_sdk.accept_license = true;` doesnt apply if you don't build your project with the nix derivation `androidenv.buildApp`, which makes sense to me, and it goes back to the problems with the nonfree licensing of the SDK.
