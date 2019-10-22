From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion 2.9 breaks packages installing custom completions
Date: Tue, 22 Oct 2019 12:31:29 +0000
Message-ID: <71662.c544939074@nixpkgs.nixlore.dev>
In-Reply-To: <71662@nixpkgs.nixlore.dev>
References: <71662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71662#issuecomment-544939074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for letting me know. Looks like `bash-completion` started hardcoding paths in the pkg-config file, so packages can no longer override the prefix in their build scripts:

```patch
--- /nix/store/a16siql5gxj5hcl763fn4krg1w4266px-bash-completion-2.8/share/pkgconfig/bash-completion.pc
+++ /nix/store/sqxcg0fssrc36kx8kfgmnrw52mkq4zb3-bash-completion-2.9/share/pkgconfig/bash-completion.pc
@@ -1,9 +1,9 @@
-prefix=/nix/store/a16siql5gxj5hcl763fn4krg1w4266px-bash-completion-2.8
-compatdir=${prefix}/etc/bash_completion.d
-completionsdir=${prefix}/share/bash-completion/completions
-helpersdir=${prefix}/share/bash-completion/helpers
+prefix=/nix/store/sqxcg0fssrc36kx8kfgmnrw52mkq4zb3-bash-completion-2.9
+compatdir=/nix/store/sqxcg0fssrc36kx8kfgmnrw52mkq4zb3-bash-completion-2.9/etc/bash_completion.d
+completionsdir=/nix/store/sqxcg0fssrc36kx8kfgmnrw52mkq4zb3-bash-completion-2.9/share/bash-completion/completions
+helpersdir=/nix/store/sqxcg0fssrc36kx8kfgmnrw52mkq4zb3-bash-completion-2.9/share/bash-completion/helpers
 
 Name: bash-completion
 Description: programmable completion for the bash shell
 URL: https://github.com/scop/bash-completion
-Version: 2.8
+Version: 2.9
```

We could use

```
PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR= "${placeholder "out"}/share/bash-completion/completions";
```

in `dconf` package to bypass this but there will probably be many similarly broken packages.
