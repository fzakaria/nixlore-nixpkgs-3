From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Mon, 25 May 2020 22:16:35 +0000
Message-ID: <23910.c633730284@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-633730284
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting to know, I'll give that a shot. but man, information about this all over the place :( I imagine the 98% thing to be done for android developers that look at the android sdk packaging is "I have a gradlew, how do I build stuff". I've been looking at this stuff for days and couldn't find an answer that didn't feel like a huge hack.

@Limvot Here's a trick to make gradle use the sdk-provided aapt2, might get around the fhs that way:

```
  # override the aapt2 that gradle uses with the nix-shipped version
  GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/28.0.3/aapt2";
```
