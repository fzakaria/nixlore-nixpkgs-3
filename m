From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Fri, 30 Dec 2016 10:38:00 +0000
Message-ID: <21387.c269756654@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269756654
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree that installation of setuid binary is a privileged operation, however that feels like "fixing the problem in the wrong place" to me as it exposes pretty much the entire surface of userns to the user. Why not just enable it in kernel then?

Userns are needed for chroot itself, too, and processes inside are running in this userns. That said, privileged userns would do too (so it's theoretically possible to write a not-less-secure setuid wrapper).

From a brief look at grsecurity kernel patches we can trivially re-allow non-privileged userns with this:
```
diff -ru3 linux-4.8.15-old/kernel/user_namespace.c linux-4.8.15/kernel/user_namespace.c
--- linux-4.8.15-old/kernel/user_namespace.c	2016-12-30 13:35:52.958240267 +0300
+++ linux-4.8.15/kernel/user_namespace.c	2016-12-30 13:36:29.609197139 +0300
@@ -84,21 +84,6 @@
 	    !kgid_has_mapping(parent_ns, group))
 		return -EPERM;
 
-#ifdef CONFIG_GRKERNSEC
-	/*
-	 * This doesn't really inspire confidence:
-	 * http://marc.info/?l=linux-kernel&m=135543612731939&w=2
-	 * http://marc.info/?l=linux-kernel&m=135545831607095&w=2
-	 * Increases kernel attack surface in areas developers
-	 * previously cared little about ("low importance due
-	 * to requiring "root" capability")
-	 * To be removed when this code receives *proper* review
-	 */
-	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SETUID) ||
-			!capable(CAP_SETGID))
-		return -EPERM;
-#endif
-
 	ns = kmem_cache_zalloc(user_ns_cachep, GFP_KERNEL);
 	if (!ns)
 		return -ENOMEM;
```
This patch could be hidden behind a scary-looking switch but it seems a more proper solution to me (if my understanding that we would already expose nearly all attack surface with the setuid wrapper anyway is correct). What do you think?
