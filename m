From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Rust: Merge "How it works section?" into previous section
Date: Sun, 05 Mar 2017 09:11:02 +0000
Message-ID: <23510.patch.5134979878a6@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/5134979878a6b27c0f82da76b9093b42adfc57f0
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 19b269af408d..faf750437d1b 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -56,21 +56,4 @@ To install the beta or nightly channel, "stable" should be substituted by
 use the function provided by this overlay to pull a version based on a
 build date.
 
-### How does it work?
-
-This section explains how the overlay works.
-
-This overlay should auto-update it-self as if you were running rustup
-each time you go through the rustChannels attributes.  It works by
-using the fetchurl builtin function to pull the same file as rustup do
-through https.
-
-The `*.toml` manifest file is then parsed (yes,
-[in Nix](https://github.com/mozilla/nixpkgs-mozilla/blob/master/lib/parseTOML.nix)
-) to extract the sha256 and the location of all the packages indexed by the
-manifest file.  Then,
-[some logic](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix)
-is used to convert the `*.toml` file into proper derivations which are used to
-pull the prebuilt binaries and to change the interpreter of the binaries using
-patchelf.
-
+The overlay automatically update itself as it uses the same source as [rustup](https://www.rustup.rs/).
