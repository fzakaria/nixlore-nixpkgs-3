From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bspwm: backport of socket unlink fix to 0.9
Date: Sat, 07 May 2016 08:34:42 +0000
Message-ID: <15284.patch.15a51fcfdb53@nixpkgs.nixlore.dev>
In-Reply-To: <15284@nixpkgs.nixlore.dev>
References: <15284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15284/commits/15a51fcfdb53c1910ad7568a30cbee1df02c868e
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/bspwm/default.nix         |  4 +-
 .../window-managers/bspwm/unlink-socket.patch | 61 +++++++++++++++++++
 2 files changed, 64 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/window-managers/bspwm/unlink-socket.patch

diff --git a/pkgs/applications/window-managers/bspwm/default.nix b/pkgs/applications/window-managers/bspwm/default.nix
index fbe7e33baadc..2c9b32ea2c0f 100644
--- a/pkgs/applications/window-managers/bspwm/default.nix
+++ b/pkgs/applications/window-managers/bspwm/default.nix
@@ -9,12 +9,14 @@ stdenv.mkDerivation rec {
     sha256 = "1efb2db7b8a251bcc006d66a050cf66e9d311761c94890bebf91a32905042fde";
   };
 
+  patches = [ ./unlink-socket.patch ];
+
   buildInputs = [ libxcb libXinerama xcbutil xcbutilkeysyms xcbutilwm ];
 
   buildPhase = ''
     make PREFIX=$out
   '';
- 
+
   installPhase = ''
     make PREFIX=$out install
   '';
diff --git a/pkgs/applications/window-managers/bspwm/unlink-socket.patch b/pkgs/applications/window-managers/bspwm/unlink-socket.patch
new file mode 100644
index 000000000000..45aad3a32eab
--- /dev/null
+++ b/pkgs/applications/window-managers/bspwm/unlink-socket.patch
@@ -0,0 +1,61 @@
+diff --git a/bspwm.c b/bspwm.c
+index 344e1f4..425000c 100644
+--- a/bspwm.c
++++ b/bspwm.c
+@@ -77,24 +77,6 @@ int main(int argc, char *argv[])
+ 		}
+ 	}
+ 
+-	if (config_path[0] == '\0') {
+-		char *config_home = getenv(CONFIG_HOME_ENV);
+-		if (config_home != NULL)
+-			snprintf(config_path, sizeof(config_path), "%s/%s/%s", config_home, WM_NAME, CONFIG_NAME);
+-		else
+-			snprintf(config_path, sizeof(config_path), "%s/%s/%s/%s", getenv("HOME"), ".config", WM_NAME, CONFIG_NAME);
+-	}
+-
+-	dpy = xcb_connect(NULL, &default_screen);
+-
+-	if (!check_connection(dpy))
+-		exit(EXIT_FAILURE);
+-
+-	load_settings();
+-	setup();
+-
+-	dpy_fd = xcb_get_file_descriptor(dpy);
+-
+ 	char *sp = getenv(SOCKET_ENV_VAR);
+ 	if (sp != NULL) {
+ 		snprintf(socket_path, sizeof(socket_path), "%s", sp);
+@@ -114,12 +96,31 @@ int main(int argc, char *argv[])
+ 	if (sock_fd == -1)
+ 		err("Couldn't create the socket.\n");
+ 
++	unlink(socket_path);
+ 	if (bind(sock_fd, (struct sockaddr *) &sock_address, sizeof(sock_address)) == -1)
+ 		err("Couldn't bind a name to the socket.\n");
+ 
+ 	if (listen(sock_fd, SOMAXCONN) == -1)
+ 		err("Couldn't listen to the socket.\n");
+ 
++	if (config_path[0] == '\0') {
++		char *config_home = getenv(CONFIG_HOME_ENV);
++		if (config_home != NULL)
++			snprintf(config_path, sizeof(config_path), "%s/%s/%s", config_home, WM_NAME, CONFIG_NAME);
++		else
++			snprintf(config_path, sizeof(config_path), "%s/%s/%s/%s", getenv("HOME"), ".config", WM_NAME, CONFIG_NAME);
++	}
++
++	dpy = xcb_connect(NULL, &default_screen);
++
++	if (!check_connection(dpy))
++		exit(EXIT_FAILURE);
++
++	load_settings();
++	setup();
++
++	dpy_fd = xcb_get_file_descriptor(dpy);
++
+ 	signal(SIGINT, sig_handler);
+ 	signal(SIGHUP, sig_handler);
+ 	signal(SIGTERM, sig_handler);
