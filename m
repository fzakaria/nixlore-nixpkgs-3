From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_progs: fix bash path
Date: Tue, 03 Feb 2015 10:18:23 +0000
Message-ID: <6109.c72626213@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109#issuecomment-72626213
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the file content after the patchPhase:

```
  * raise and lower both the bset and pI capabilities before invoking
- * /bin/bash (hardcoded right now).
+ * bash (hardcoded right now).
  *
@@ -558,6 +558,6 @@ int main(int argc, char *argv[], char *envp[])
        } else if ((!strcmp("--", argv[i])) || (!strcmp("==", argv[i]))) {
-           argv[i] = strdup(argv[i][0] == '-' ? "/bin/bash" : argv[0]);
+           argv[i] = strdup(argv[i][0] == '-' ? "bash" : argv[0]);
            argv[argc] = NULL;
-           execve(argv[i], argv+i, envp);
-           fprintf(stderr, "execve /bin/bash failed!\n");
+           execvpe(argv[i], argv+i, envp);
+           fprintf(stderr, "execvpe bash failed!\n");
            exit(1);
@@ -583,3 +583,3 @@ int main(int argc, char *argv[], char *envp[])
                   "  ==             re-exec(capsh) with args as for --\n"
-                  "  --             remaing arguments are for /bin/bash\n"
+                  "  --             remaing arguments are for bash\n"
```
