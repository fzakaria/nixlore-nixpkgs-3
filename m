From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Chromium updates with GN build
Date: Thu, 03 Nov 2016 02:45:14 +0000
Message-ID: <20120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20120
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should update Chromium to the latest versions along with the transition to GN and split up flash/widevine plugins.

However, the **flash plugin currently doesn't work** and I have no time digging through this properly, so if anyone got time to fix it, feel free to merge these with or without the fix of the flash plugin. The fix should be quite easy, but if it should get more involved I think it's better to have a broken flash plugin than a browser with tons of CVEs out there.

The work includes part of my initiel transition to the GN build system and a modified cc-wrapper from @bendlas to handle `@response` files during ninja build.

I've updated the Chromium versions to the latest ones, build and tests can be found here:

https://headcounter.org/hydra/eval/338754
(At the time of writing this, the builds aren't finished yet)

Note that the tests for beta and dev will probably fail, another issue which can wait for a while (until 55 becomes stable).

Cc: @grahamc,, @rycee, @FRidh, @fpletz, @NeQuissimus, @vcunat (participants in #19884 and #20078)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20120
base-commit: 64902aebb0dbc839a3bfd52f65a024b4e7a77e6c
