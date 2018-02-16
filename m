From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Fri, 16 Feb 2018 11:43:38 +0000
Message-ID: <32751.rc168736256@nixpkgs.nixlore.dev>
In-Reply-To: <32751.patch.201cc158cb88@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev> <32751.patch.201cc158cb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#discussion_r168736256
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -258,6 +258,7 @@ in rec {
>    tests.firefox = callTest tests/firefox.nix {};
>    tests.firewall = callTest tests/firewall.nix {};
>    tests.fleet = callTestOnTheseSystems ["x86_64-linux"] tests/fleet.nix {};
> +  tests.fwupd = callTest tests/fwupd.nix {};

This is a problem on Hydra.  It causes build during evaluation, most likely due to the code around `listFiles`.  It's probably the cause why it doesn't have resources to evaluate trunk-combined ATM.  I disabled the test for now.
