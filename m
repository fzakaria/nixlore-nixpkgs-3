From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pkgs.nixosTest: Emphasize propagation of pkgs
Date: Tue, 02 Oct 2018 20:45:02 +0000
Message-ID: <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684/commits/5a8bddf16c60a97668c30077fc084510de6935c4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d25b0807e9cf..fb124cbcaebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22245,10 +22245,14 @@ with pkgs;
 
 
   /*
-   * Run a NixOS VM network test.
+   * Run a NixOS VM network test using this evaluation of Nixpkgs.
    *
-   * This is equivalent to `import ./make-test.nix` from the NixOS manual
-   * For details see https://nixos.org/nixos/manual/index.html#sec-nixos-tests
+   * It is mostly equivalent to `import ./make-test.nix` from the
+   * NixOS manual[1], except that your `pkgs` will be used instead of
+   * letting NixOS invoke Nixpkgs again. If a test machine needs to
+   * set NixOS options under `nixpkgs`, it must set only the
+   * `nixpkgs.pkgs` option. For the details, see the Nixpkgs
+   * `pkgs.nixos` documentation.
    *
    * Parameter:
    *   A NixOS VM test network, or path to it. Example:
@@ -22264,8 +22268,8 @@ with pkgs;
    * Result:
    *   A derivation that runs the VM test.
    *
-   * For the interaction between Nixpkgs and NixOS configuration
-   * consult the pkgs.nixos function documentation.
+   * [1]: For writing NixOS tests, see
+   *      https://nixos.org/nixos/manual/index.html#sec-nixos-tests
    */
   nixosTest =
     let
