From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Tue, 14 Apr 2020 22:15:35 +0000
Message-ID: <80550.c613708235@nixpkgs.nixlore.dev>
In-Reply-To: <80550@nixpkgs.nixlore.dev>
References: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550#issuecomment-613708235
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`plasmashell` uses the KCrash framework to handle its respawning.
To use the wrapper, it basically boils down to the following 1 line of change:
```diff
diff --git a/shell/main.cpp b/shell/main.cpp
index 7f54a4671..516e01168 100644
--- a/shell/main.cpp
+++ b/shell/main.cpp
@@ -152,6 +152,7 @@ int main(int argc, char *argv[])
     QObject::connect(QCoreApplication::instance(), &QCoreApplication::aboutToQuit, corona, &QObject::deleteLater);
 
     if (!cliOptions.isSet(noRespawnOption) && !cliOptions.isSet(testOption)) {
+        KCrash::setApplicationFilePath("PATH_TO_WRAPPER");
         KCrash::setFlags(KCrash::AutoRestart);
     }
```
So if anyone can figure out, how to pass the actual wrapper path to `KCrash::setApplicationFilePath();` we'd have a solution for this problem…
