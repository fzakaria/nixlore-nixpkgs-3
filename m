From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `gd` build on Darwin
Date: Sat, 11 Jun 2016 17:51:37 +0000
Message-ID: <16119.c225380260@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119#issuecomment-225380260
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix computes precise run-time dependencies by scanning the outputs for store path references. Adding something to `buildInputs` primarily serves to augment the environment the builder is running in. The reason why adding a library to inputs often causes it to be included in the run-time dependencies is literally because the output artefact contains a string that references the library's store path. For example, if you do `echo ${someUnrelatedLibrary} > $out/this-is-a-file.txt` somewhere in the build script, then `someUnrelatedLibrary` will be included in the run-time closure.
