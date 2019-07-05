From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Fri, 05 Jul 2019 14:18:32 +0000
Message-ID: <51161.c508773537@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-508773537
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's probably just unchanged by this PR, but it could be improved if you care about the package. It […] doesn't respect $NIX_BUILD_CORES – instead it detects how many threads the machine can run.

If that is still an issue, adding
```
mk_add_options MOZ_MAKE_FLAGS="-j$NIX_BUILD_CORES"
```
to the .mozconfig appears to solve that.

~I'll try building 28.6.0.1 and open a new PR once/if I get it to work, if nobody minds - might take awhile to get my local test compilations done though.~

~EDIT: 28.6.0.1 isn't working for me, maybe I'm doing something wrong in my expression. buildPhase goes fine, installPhase aborts. complains about missing files expected in the package-manifest. tried to have the configuration and build process as close to the docs and Arch PKGBUILD but no luck~

EDIT 2: 28.4.1 and 28.2.1 give same build error. :confused: 
```
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:90: Missing file(s): bin/browser/extensions/{972ce4c6-7e08-4474-a285-3208198ce6fd}/chrome.manifest
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:102: Missing file(s): bin/browser/chrome/webide
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:103: Missing file(s): bin/browser/chrome/webide.manifest
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:104: Missing file(s): bin/browser/defaults/preferences/webide-prefs.js
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:107: Missing file(s): bin/browser/chrome/devtools
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:108: Missing file(s): bin/browser/chrome/devtools.manifest
Error: /build/palemoon-src/obj-x86_64-pc-linux-gnu/application/palemoon/installer/package-manifest:109: Missing file(s): bin/browser/defaults/preferences/devtools.js
```
Those files do exist on Arch at least, wonder what's different…

---

Someone should review if the official branding option should be kept though. My understanding of [this statement](https://github.com/NixOS/nixpkgs/pull/36917#issuecomment-373082496) is "yes, as long as we don't replace the bundled libraries"?
Then I'd assume copying their [settings for official builds](http://developer.palemoon.org/Developer_Guide:Build_Instructions/Pale_Moon/Linux#head:Mozconfig_Files), possibly pointing to slightly different dirs for `mk_add_options MOZ_OBJDIR` and `ac_add_options --x-libraries`, will be fine.
