From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 16:51:05 +0000
Message-ID: <64350.c508939657@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508939657
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't completely understand what's happening but I'm pretty sure that postInstall script is breaking it. If I understood correctly git-stash used to be a shell script, and now it's a symlink. This patch fixes the issue.

```diff
diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 7d0b28bd6cc..e49c4ad57b8 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -162,7 +162,7 @@ stdenv.mkDerivation {
       EOS
       )"
       perl -0777 -i -pe "$SCRIPT" \
-        $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,stash,submodule,subtree,web--browse}
+        $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
 
 
       # Also put git-http-backend into $PATH, so that we can use smart
```

I haven't tested this on master yet. What I don't understand is why resulting package is even working after that script.
