From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Tue, 10 Dec 2019 17:03:12 +0000
Message-ID: <75443.c564131449@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564131449
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, it's also possible that this is due to my misuse/misunderstanding of wrapGAppsHook, I followed the gnome-music example in [the manual](https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues). But the following seems to fix it, for [nixos-unstable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L44-L46). The question is, is this a necessary and good patch?

```diff
--- pkgs/build-support/setup-hooks/wrap-gapps-hook.sh   2019-12-10 17:00:45.264978439 +0000
+++ pkgs/build-support/setup-hooks/wrap-gapps-hook.sh.new       2019-12-10 17:00:39.333978461 +0000
@@ -42,7 +42,9 @@
   fi
 
   for v in ${wrapPrefixVariables:-} GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
-    gappsWrapperArgs+=(--prefix "$v" : "${!v}")
+    if [ -n "${!v}" ]; then
+      gappsWrapperArgs+=(--prefix "$v" : "${!v}")
+    fi
   done
 
   if [[ -z "${dontWrapGApps:-}" ]]; then

```

I have added this as PR #75450
