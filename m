From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Mon, 01 Jun 2020 09:41:28 +0000
Message-ID: <88012.c636742754@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-636742754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, abit late but I figured I should chime in.

> And for all the `sed`s, I think it is better to replace elements in the default config so that is works with NixOS instead of copying it and changing elements. This shows what we actually replace in the default config, and should be easier to maintain if the default config changes.

The reasoning behind that in `palemoon` is:

- The Linux build pages instruct us to create the file ourselves and fill in the settings we need, there doesn't appear to be a default config shipped (or I just wasn't able to find it).
- We are compiling Palemoon with official branding so the build configuration with all our changes must be a-OK and ideally visible for upstream to verify at any point.

If this fork ships its default configuration and doesn't use official branding, then I think `substituteInPlace`ing the shipped configuration is prolly the better approach.

---

I gave the derivation a quick look and overall it looks alright to me, but my head is currently in other projects right now. You're missing `\` newline escapes all over the `substituteInPlace` command, that's why it currently fails.

```sh
    substituteInPlace $MOZCONFIG \
      --replace "mk_add_options PYTHON=/usr/bin/python2" "mk_add_options PYTHON=${python2}/bin/python2" \
      --replace "mk_add_options AUTOCONF=/usr/bin/autoconf-2.13" "mk_add_options AUTOCONF=${autoconf213}/bin/autoconf" \
      --replace "ac_add_options --x-libraries=/usr/lib" "ac_add_options --x-libraries=${lib.makeLibraryPath [ xorg.libX11 ]}" \
      --replace "_BUILD_64=1" "_BUILD_64=${lib.optionalString stdenv.hostPlatform.is64bit "1"}" \
      --replace "mk_add_options MOZ_OBJDIR=/home/$USER/build/wbbuild/" ""
```

That should get you through the current build problems.
