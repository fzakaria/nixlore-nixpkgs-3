From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Fix the license (unfree)
Date: Mon, 13 Apr 2020 10:55:42 +0000
Message-ID: <85084.c612852901@nixpkgs.nixlore.dev>
In-Reply-To: <85084@nixpkgs.nixlore.dev>
References: <85084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85084#issuecomment-612852901
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had another look:
- Most/all other distributions only use the Apache-2.0 license
- But:
  - Android Studio requires one to download the Android SDK (I could neither skip this step on a new installation nor deselect core components) which is under a proprietary license (as linked above)
  - `NOTICE.txt` is included in the distribution from Google that we ship: `at $(nix-build --no-out-link -A android-studio.unwrapped)/NOTICE.txt` (i.e. not from any additional downloads)
  - There are some CLion references (which is proprietary) and the Android Studio NDK plugin (which is based on CLion) might be bundled by default (see e.g. https://twitter.com/clion_ide/status/603993226400399360?lang=en).

So the licensing situation isn't really clear but IMO it would be best to assume an unfree license (proprietary parts) as that would be way less problematic than the other way around (and since the Android SDK is unfree it's not possible to use Android Studio under a free license anyway as those extra downloads are required by default).
