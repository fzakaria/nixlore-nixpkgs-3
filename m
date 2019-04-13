From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Deadbeef_0.7.2_=E2=86=92_1.8.0?=
Date: Sat, 13 Apr 2019 15:12:08 +0000
Message-ID: <59187.c482819154@nixpkgs.nixlore.dev>
In-Reply-To: <59187@nixpkgs.nixlore.dev>
References: <59187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-482819154
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installPhase` seemed to be messing things up. Using `dontPatchELF = true;` resolves the issue for me. With that the warning did not show up. Not sure what consequences this has for the other elf-files.

EDIT: Ah, didn't notice you pushed a new version. Your patch is much cleaner than using dontPatchELF!
