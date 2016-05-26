From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio can't work with read-only sdk from nixstore
Date: Thu, 26 May 2016 09:32:40 +0000
Message-ID: <14903.c221823383@nixpkgs.nixlore.dev>
In-Reply-To: <14903@nixpkgs.nixlore.dev>
References: <14903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-221823383
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga That seems to me like the way to go for Android development. Is there some way to get that into nixpkgs in a clean manner? At the moment Android Studio seems useless on NixOS without such FHS additions. The package for Steam seems to do something similar.

Edit:
@the-kenny it doesn't seem to me you can install packages using `android`, as `pkgs.androidenv.androidsdk_6_0_extras` is being used as `ANDROID_HOME`. It might be better to put androidsdk in `$HOME` and let `android`/`android-studio` do its thing with packages. It does go against the philosophy behind NixOS, but the applications seem too entangled and reliant on writable `ANDROID_HOME` to be practical. It seems similar to how Steam is working atm.
