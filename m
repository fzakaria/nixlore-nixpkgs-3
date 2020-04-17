From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 17 Apr 2020 20:08:08 +0000
Message-ID: <76420.c615441368@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-615441368
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok I've reached the end of my investigation. You can't accept the license through nix configuration, so flutter doctor will always report the license status as unknown. the `android_sdk.accept_license` value just throws an error if false; it doesnt write as accepted in the nix store's androidsdk (like in `androidsdk_9_0`). Therefore, flutter will never see the license as accepted and the usual way to address the license issue `flutter doctor --android-licenses` does nothing as it tries to write to the nix store path, which is of course read only.
> 
> Here's the relevant check, but this does not write the license as accepted in the SDK
> https://github.com/NixOS/nixpkgs/blob/5be571eea1e3d6815656fe5342a40c2167911123/pkgs/development/mobile/androidenv/compose-android-packages.nix#L192-L195
> 
> Here are the relevant issues I found:
> #23910 (ongoing issue)
> [#28348 (comment)](https://github.com/NixOS/nixpkgs/pull/28348#issuecomment-540964365) (issue plus this comment describes the weakness of android_sdk.accept_license config option)
> #75603 (Larger android nonfree licensing issue)
> 
> For now, I will use my home path to store the SDK and accept the license there, or see if i can work around flutter with license status unknown.

This probably happens because the SDK in the store is read only and the dialog wants to write to it. Do you know what format this "accepted license" thing is (output of `flutter doctor --android-licenses`)
