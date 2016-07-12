From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Tue, 12 Jul 2016 12:16:32 +0000
Message-ID: <16752.c232029958@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232029958
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some testing notes.

After starting android-studio and running the setup wizard, a dialog window pops up:

```
Unable to run mksdcard SDK tool.
One common reason for this is missing 32 bit compatibility libraries.
Please fix the underlying issue and retry.
```

I can only click "retry" or "cancel". Pressing "retry" just shows the same message agin and "cancel" shows the installer log:

```
Downloading android-sdk_r22.6.2-linux.tgz from https://dl.google.com/android/android-sdk_r22.6.2-linux.tgz
Unpacking android-sdk_r22.6.2-linux.tgz
/usr/bin/tar xzvfC /tmp/AndroidStudio0FirstRun/android-sdk_r22.6.2-linux.tgz /tmp/AndroidStudio0FirstRun/android-sdk_r22.6.2-linux.tgz-unpacked
Unable to run mksdcard SDK tool.
```

Is it trying to run prebuilt binaries without correct interpreter (e.g. /lib/ld-linux.so)?

I can move forward by clicking "finish" at this point and see the Welcome screen where I can chose e.g. "Start a new Android Studio Project". However, selecting that results in:

```
Your Android SDK is missing, out of date, or is missing templates.
You can configure your SDK via Configure | Project Defaults | Project Structure | SDKs
```

Going there (Configure -> ...) I see two misconfigurations (highlighted in the status bar), the "Android SDK location" is empty (I set it to ~/Android/Sdk (because I noted that path during the setup wizard). Then there is the blocker: "Please choose a valid JDK directory". The JDK location is already filled: /nix/store/3y10awsnnf20hv66gbr06dm821czgi42-openjdk-8u102b04/lib/openjdk, but apparently the wizard doesn't like that path (or it actually _is_ wrong).

Any ideas?
