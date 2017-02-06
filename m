From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Mon, 06 Feb 2017 00:40:52 +0000
Message-ID: <16752.c277563517@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-277563517
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think I've run into a bug related to this, and I'm not sure if it's a NixOS problem or not.

I'm trying to build microG as part of AOSP in a FHS env, and I keep getting a license error from the Android Gradle plugin:

> You have not accepted the license agreements of the following SDK components:
>  [Android SDK Platform 24, Android SDK Build-Tools 24.0.3].
 > Before building your project, you need to accept the license agreements and complete the installation of the missing components using the Android Studio SDK Manager.
> Alternatively, to learn how to transfer the license agreements from one workstation to another, go to http://d.android.com/r/studio-ui/export-licenses.html

I have followed the instructions in that link, but it seems like nothing I try results in the Gradle plugin picking up the license acceptances.

For reference, I've installed: 
* androidenv.platformTools
* androidenv.androidsdk_7_0
* androidenv.platforms.platform_24
* androidenv.buildTools modified to use 24.0.3

So yeah. Any ideas what's the cause of this?
