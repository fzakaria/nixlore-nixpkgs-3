From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Tue, 01 Apr 2014 19:47:38 +0000
Message-ID: <2015.c39250130@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39250130
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: `strace` to the rescue! Both VNC and SPICE error is fixed with this small patch:

```
diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 3a47428..5beb049 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     # GI_TYPELIB_PATH is needed at runtime for GObject stuff to work
     for file in "$out"/bin/*; do
       wrapProgram $file --prefix GI_TYPELIB_PATH : $GI_TYPELIB_PATH \
-                        --prefix LD_LIBRARY_PATH : ${gtk3}/lib/:${libvirt-glib}/lib/:${vte}/lib \
+                        --prefix LD_LIBRARY_PATH : ${gtk3}/lib/:${libvirt-glib}/lib/:${vte}/lib:${gtkvnc}/lib${optionalString spiceSupport ":${spice_gtk}/lib"} \
                         --prefix GSETTINGS_SCHEMA_DIR : $out/share/glib-2.0/schemas \
                         --prefix XDG_DATA_DIRS : "$out/share:${gsettings_desktop_schemas}/share:\$XDG_DATA_DIRS"
     done
```
