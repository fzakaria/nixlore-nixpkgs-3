From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 04 Apr 2020 13:59:17 +0000
Message-ID: <76420.c609032722@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609032722
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babariviere thanks for the fast response. I can reproduce the problem with your repository.

With Android Studio 3.5.3:
* good: the built-in Terminal in Android Studio works
* bad: the Dart Analyzer crashes on startup with Android Studio showing the following error message `Flutter device daemon #1: process exited during startup. Exit code: 139, stderr:`. This makes navigation the code basically unusable, since I cannot jump to definitions etc.

With Android Studio 3.6.2:
* good: the Dart Analyzer works again
* bad: the built-in Terminal does not work and always immediately closes when I try to open it. This seems to have nothing to do with your flutter package though, but seems to be a defect in Android Studio somehow, since it also happens without using your flutter packages.

I thought you might be using an Android Studio version > 3.5.3, since for me the dart analyzer always crashed on the older versions and I hoped this is a known issue, but apparently this only happens on my system. Do you have any idea how I could debug this?
