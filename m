From: "myguidingstar" <myguidingstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update android sdk, add license config option and selectable build tools
Date: Thu, 01 Nov 2018 04:07:46 +0000
Message-ID: <48848.c434924507@nixpkgs.nixlore.dev>
In-Reply-To: <48848@nixpkgs.nixlore.dev>
References: <48848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48848#issuecomment-434924507
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicknovitski @Mic92 this pull request also breaks `androidenv.emulateApp` because older versions use `/libexec/tools/android create avd` to create a new virtual device. Now it yells `Error: Flag '-t' is not valid for 'create avd'.`
The command also says `The "android" command is deprecated.` and suggests android studio, `sdkmanager` and `avdmanager` instead.
