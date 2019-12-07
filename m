From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 15:27:34 +0000
Message-ID: <36759.c562860521@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562860521
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will setting ANDROID_HOME fix the crash?

Probably not, their code uses the .AndroidStudioX.Y dirs in user's home to detect android studio [(here)](https://github.com/flutter/flutter/blob/e58dc16d7bec7199190f1408667e24e38328cc3b/packages/flutter_tools/lib/src/android/android_studio.dart)
Looks like there is a file `$HOME/.AndroidStudioX.Y/system/.home` which points to android studio install dir. Flutter is using that to find the java binary.

On a side note, now that I look in there, there is a config called `android-studio-dir` which can also be used to supply android studio install. There's also a config `android-sdk` which supersedes `ANDROID_HOME`.

As for upstream patching, moving lockfile out of install dir is reasonable. But I don't know how to ask them about the `version` file in install root. Maybe open separate issues when we're ready.
