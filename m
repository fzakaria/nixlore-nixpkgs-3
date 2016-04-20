From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] elixir: set ERL_LIBS for elixir apps
Date: Wed, 20 Apr 2016 21:11:20 +0000
Message-ID: <14858.patch.2d6d9682bb8a@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/2d6d9682bb8a910f3eb5f0be8d5687c753e9732c
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously Elixir didn't correct set the ERL_LIBS environment
variable for the OTP Applications that it supplies. This
change fixes that
---
 pkgs/development/interpreters/elixir/default.nix   | 2 ++
 pkgs/development/interpreters/elixir/setup-hook.sh | 5 +++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/interpreters/elixir/setup-hook.sh

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index e45c6784e949..b612033c8e5a 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
   LANG = "en_US.UTF-8";
   LC_TYPE = "en_US.UTF-8";
 
+  setupHook = ./setup-hook.sh;
+
   buildFlags = if debugInfo
    then "ERL_COMPILER_OPTIONS=debug_info"
    else "";
diff --git a/pkgs/development/interpreters/elixir/setup-hook.sh b/pkgs/development/interpreters/elixir/setup-hook.sh
new file mode 100644
index 000000000000..2ed3b2e6454b
--- /dev/null
+++ b/pkgs/development/interpreters/elixir/setup-hook.sh
@@ -0,0 +1,5 @@
+addErlLibPath() {
+    addToSearchPath ERL_LIBS $1/lib/elixir/lib
+}
+
+envHooks+=(addErlLibPath)
