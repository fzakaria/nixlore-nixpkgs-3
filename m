From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compiling rtl-sdr and rtl_433 fails
Date: Sat, 07 Mar 2020 16:02:39 +0000
Message-ID: <81985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81985
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cross compiling rtl-sdr and rtl_433 (for raspberry pi) fails.

I've fixed one issue locally (preventing rtl-sdr from building), which has to do with correct native/buildinputs.
However, the other issue is that the linker can't be found for the rtl_433 build.

**To Reproduce**

The issue where cmake is missing can be reproduced by running `nix build -f channel:nixos-unstable pkgsCross.raspberryPi.rtl_433`.

```diff
diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index 4e9badaa6c5..fa2dc8e0068 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0lmvsnb4xw4hmz6zs0z5ilsah5hjz29g1s0050n59fllskqr3b8k";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig cmake ];
   buildInputs = [ cmake libusb1 ];
 
   # TODO: get these fixes upstream:
```

After applying the patch above (on a local fork), the error changes from `cmake not found` to `  FileNotFoundError: [Errno 2] No such file or directory: 'ldd': 'ldd'`.

**Expected behavior**

Successful build of rtl_433 (and its dependencies).

**Additional context**

I've fixed this before by manually changing the linker path in the cmake files, but I'm not sure anymore how I did that, and I think the actual issue must be solved here instead of monkeypatching the cmake files.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
user@nixos-asus:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7-hardened, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(rick): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

Maybe @earldouglas has any insights?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81985
