From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: openconnect support not working with nmcli and nmtui
Date: Fri, 19 May 2017 12:33:27 +0000
Message-ID: <25915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25915
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The default version of NetworkManager comes with the tools `nmcli` and `nmtui`, which should be able to be used to activate a correctly configured openconnect VPN connection.  While with the networkmanager applet everything works correctly, the command line tools do not.  This is because the applet calls openconnect via the (correctly patched) nm-openconnect-service, while the console tools do so via a helper function that comes with the networkmanager package itself, see [NetworkManager source](https://github.com/NetworkManager/NetworkManager/blob/master/clients/common/nm-vpn-helpers.c#L206-L222)

I can confirm that patching this to the correct openconnect binary path works.  However, that introduces a direct dependency of the networkmanager package to the openconnect package.

Maybe Related: #7908

### Steps to reproduce
- create a working openconnect VPN connection with nmapplet
- try to activate it via `nmcli --ask c up <NAME>`
- observe error that openconnect binary could not be found
- patch networkmanager source in clients/common/nm-vpn-helpers.c
- observe the command succeed

patch:
```
diff --git a/clients/common/nm-vpn-helpers.c b/clients/common/nm-vpn-helpers.c
index 15611c45c..4a7444d3a 100644
--- a/clients/common/nm-vpn-helpers.c
+++ b/clients/common/nm-vpn-helpers.c
@@ -203,23 +203,8 @@ nm_vpn_openconnect_authenticate_helper (const char *host,
 	gboolean ret;
 	char **strv = NULL, **iter;
 	char *argv[4];
-	const char *path;
-	const char *const DEFAULT_PATHS[] = {
-		"/sbin/",
-		"/usr/sbin/",
-		"/usr/local/sbin/",
-		"/bin/",
-		"/usr/bin/",
-		"/usr/local/bin/",
-		NULL,
-	};
-
-	path = nm_utils_file_search_in_paths ("openconnect", "/usr/sbin/openconnect", DEFAULT_PATHS,
-	                                      G_FILE_TEST_IS_EXECUTABLE, NULL, NULL, error);
-	if (!path)
-		return FALSE;
 
-	argv[0] = (char *) path;
+	argv[0] = "@openconnect@/bin/openconnect";
 	argv[1] = "--authenticate";
 	argv[2] = (char *) host;
 	argv[3] = NULL;
```
with the corresponding `substitueInplace` in the build script.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25915
