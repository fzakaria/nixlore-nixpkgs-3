From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Fri, 30 Oct 2015 19:25:38 +0000
Message-ID: <10219.c152624795@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-152624795
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: When launched from cli, the program indeed report an error in attempting at creating the
sycoca db when no other kde4 program have been started on the machine (i.e: no pre-existing kdeinit4 process). The error is:

```
kbuildsycoca4 running...
kbuildsycoca4: ERROR creating database '/nix/store/8b317fl841x6wfws9pzdy6wdlgdaymzp-digikam-sycoca-4.12.0/var/lib/kdesycoca/digikam-4.12.0.sycoca'! Insufficient permissions in target directory.
```

but seem harmless.

When I quit the application and start it again, I get no error. 

I dug a little deeper at first and found out that this is an error thrown by the `kdeinit4: kded4 [kdeinit]` service launched by `kdeinit4`. This error can't be observed by launching the application
in the following way:

```
kdeinit4 --no-kded +digikam
```

which prevent the launch of the `kded4` service.

I tried to patch the `kded` service in the following way:

```
diff --git a/kded/kded.cpp b/kded/kded.cpp
index e76b614..510bd07 100644
--- a/kded/kded.cpp
+++ b/kded/kded.cpp
@@ -84,6 +84,10 @@ extern QDBUS_EXPORT void qDBusAddSpyHook(void (*)(const QDBusMessage&));

 static void runBuildSycoca(QObject *callBackObj=0, const char *callBackSlot=0, const char *callBackErrorSlot=0)
 {
+   const bool skipSycocaBuild = true;
+   if (skipSycocaBuild)
+      return;
+
    const QString exe = KStandardDirs::findExe(KBUILDSYCOCA_EXENAME);
    Q_ASSERT(!exe.isEmpty());
    QStringList args;
```

to no avail (had the same problem).
