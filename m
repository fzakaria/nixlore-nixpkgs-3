From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Wed, 17 Apr 2019 05:11:53 +0000
Message-ID: <59652.c483939552@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#issuecomment-483939552
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+let
+  pulsecore = runCommand "pulseaudio-sources" {} ''
+    tar -xf ${pulseaudio.src}
+    mv pulseaudio*/src/pulsecore $out
+  '';
+in
+  stdenv.mkDerivation rec {
+  pname = "pulseaudio-module-sndio";

Bad indent. I would do

+in stdenv.mkDerivation rec {

Also

-    description = "A small audio and MIDI framework, originally part of the OpenBSD project.";
+    description = "A small sound server and an audio and MIDI framework, originally part of the OpenBSD project.";

In general, it would be nice to split this into sndiod, libsndio and tools (aucat and etc).

In which case I would vote for enabling libsndio support in all packages by default, as it is tiny (73Kb, which is smaller than even libcardiacarrest at 87Kb, because libpulse has such a huge number of symbols that just stubbing them out takes 87Kb) and nixpkgs has libpulseaudio with its megabites of closure size enabled by default anyway.

If you are feeling lazy, then please at least make `libsndio` an alias to `sndio` and refer as `libsndio` in other packages, I'll split `sndio` into pieces when I have time.
