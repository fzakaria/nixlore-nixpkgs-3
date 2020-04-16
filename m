From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Thu, 16 Apr 2020 20:16:57 +0000
Message-ID: <76420.c614872461@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-614872461
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tgunnoe can you show me the content of ../nixpkgs directory ? It looks like it might be the issue. Otherwise, you can take a look at my example repo here: https://github.com/babariviere/flutter-nix-hello-world. It has a working default.nix/shell.nix file.
> 
> @mpfaff I could do it, but I have no Mac to test it. If you can help me with testing, I will gladly do it.

@babariviere I tried the example repository as well with the same result (flutter doctor printing ` ✗ Android license status unknown.` the example repo you updated doesnt have `android_sdk.accept_license = true;` either; I was unsuccessful in my attempt to add it (status unknown again). However,

```
$ flutter doctor --android-licenses
```
produces:
```
A newer version of the Android SDK is required. To update, run:
/nix/store/cvmb6cmwdg5dbvyir5fj3l28j7nwgzrs-androidsdk/libexec/android-sdk/tools/bin/sdkmanager --update
```
which, when ran, shows the license accepting document properly, but yields:
```
Accept? (y/N): y
Warning: Failed to read or create install properties file.
done
```
Because of course, its not writable here.

I'm trying not to abandon the nix way and using android-studio to download/accept licenses.
