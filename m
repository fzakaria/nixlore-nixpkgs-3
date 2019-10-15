From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Twitch-Chat-Downloader: init at 3.2.0
Date: Tue, 15 Oct 2019 05:02:30 +0000
Message-ID: <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166/commits/97e110915eed700bc345abc637f198900186a0aa
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Petter Kraabøl's Twitch-Chat-Downloader tool to Nixpkgs, enabling
people to archive Twitch [1] messaging history.

[1] https://www.twitch.tv/
---
 .../twitch-chat-downloader/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/networking/twitch-chat-downloader/default.nix

diff --git a/pkgs/tools/networking/twitch-chat-downloader/default.nix b/pkgs/tools/networking/twitch-chat-downloader/default.nix
new file mode 100644
index 000000000000..7bb4a5401849
--- /dev/null
+++ b/pkgs/tools/networking/twitch-chat-downloader/default.nix
@@ -0,0 +1,35 @@
+{ fetchFromGitHub
+, lib
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "Twitch-Chat-Downloader";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "PetterKraabol";
+    repo = "Twitch-Chat-Downloader";
+    rev = version;
+    sha256 = "1fh5h2nsn2lwkn8wkr3b9zxwwnd3arcqcf51h6lwcflgv4n39m1j";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    python-dateutil
+    pytz
+    requests
+    twitch-python
+  ];
+
+  # Twitch-Chat-Download has no tests at all. Sanity check the command manually.
+  checkPhase = ''
+    "$out"/bin/tcd --help >/dev/null
+  '';
+
+  meta = with lib; {
+    description = "Download chat messages from past broadcasts on Twitch";
+    license = licenses.mit;
+    homepage = "https://github.com/PetterKraabol/Twitch-Chat-Downloader";
+    maintainers = with maintainers; [ strager ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e87f34a02842..302632156ba7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7164,6 +7164,8 @@ in
     libX11 = xorg.libX11;
   };
 
+  twitch-chat-downloader = callPackage ../tools/networking/twitch-chat-downloader { };
+
   twitterBootstrap = callPackage ../development/web/twitter-bootstrap {};
 
   txr = callPackage ../tools/misc/txr { stdenv = clangStdenv; };
