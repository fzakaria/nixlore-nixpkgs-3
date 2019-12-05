From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JDK issues
Date: Thu, 05 Dec 2019 23:58:01 +0000
Message-ID: <75055.c562371736@nixpkgs.nixlore.dev>
In-Reply-To: <75055@nixpkgs.nixlore.dev>
References: <75055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75055#issuecomment-562371736
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding  `fontconfig` to your `targetPkgs`.

I assume you are building Android 10? I encountered the same issue. It is not an issue with jdk from nixpkgs, but rather the prebuilt jdk that AOSP includes in their source checkouts.

For reference:
https://issuetracker.google.com/issues/145064117
https://groups.google.com/forum/?utm_medium=email&utm_source=footer#!msg/android-building/ZprmSu5ZAkg/D0kQFvGxAAAJ

See also my own build env for android:
https://github.com/danielfullmer/NixDroid/blob/40f6047a1884fba378b4256e81ef83df699527c7/buildenv.nix#L39
