From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 17 Apr 2020 14:45:55 +0000
Message-ID: <76420.c615285774@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-615285774
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i need to provide an override for the derivation `androidsdk_9_0` and set `android_sdk.accept_license = true;` there, since i'm calling the derivation by using `ANDROID_HOME = "${androidsdk_9_0}/libexec/android-sdk";`

If I don't use set `ANDROID_HOME` as above, it finds my SDK at `/home/tgunnoe/Android/Sdk`.
with `androidsdk_9_0` command `flutter doctor --verbose` shows the SDK versions as: `Platform android-28, build-tools 28.0.3`, and by using `/home/tgunnoe/Android/Sdk` the versions are shown as `Platform android-29, build-tools 29.0.3`

I believe there is a version mismatch with license accepting?
