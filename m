From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Thu, 15 Aug 2019 09:36:03 +0000
Message-ID: <65247.c521581587@nixpkgs.nixlore.dev>
In-Reply-To: <65247@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#issuecomment-521581587
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay looks like this line is causing the trace:
https://github.com/NixOS/nixpkgs/blob/07cf130686d98e05166dfdffe10dcac64379f415/pkgs/applications/networking/browsers/chromium/common.nix#L153
Which complains because the current oldest chromium version in nixpkgs is 76, so there is no point in keeping that old patch.

What I don't understand is why the trace only appears on this PR. It should pop up every time you eval chromium on a non-clang machine (e.g. x86 linux). What would make more sense is the patch below that, which is aarch64 specific. Aarch64 chromium probably wasn't eval'd by ofBorg before because the jdk was unfree and the aarch64 specific patch is also for an outdated version. But that is not the one the trace complains about.

@lopsided98 maybe just remove both outdated patches?

(CC chromium maintainers @bendlas @ivan)
