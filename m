From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion 2.9 breaks packages installing custom completions
Date: Thu, 07 Nov 2019 12:04:20 +0000
Message-ID: <71662.c551051971@nixpkgs.nixlore.dev>
In-Reply-To: <71662@nixpkgs.nixlore.dev>
References: <71662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71662#issuecomment-551051971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inigomartinez’s PR looks fine to me.

Here is a diff between bash-completion.pc built from https://github.com/scop/bash-completion/commit/aa5b46e245013bef9a30c34a7a226779320dc6ee with the revert patch and https://github.com/scop/bash-completion/commit/42837bc5df1c31aa2b79a9838d1b1c9c8d04d9f6:

```diff
--- /nix/store/agd6rdgrfjj93sjrwl6x5a7kg5ayzn16-bash-completion-2.9/share/pkgconfig/bash-completion.pc
+++ /home/jtojnar/Projects/nixpkgs/result/share/pkgconfig/bash-completion.pc
@@ -1,7 +1,10 @@
-prefix=/nix/store/agd6rdgrfjj93sjrwl6x5a7kg5ayzn16-bash-completion-2.9
-compatdir=${prefix}/etc/bash_completion.d
-completionsdir=${prefix}/share/bash-completion/completions
-helpersdir=${prefix}/share/bash-completion/helpers
+prefix=/nix/store/z5jbdz0g2ipjpajm1j6s08hf2wi7lg9n-bash-completion-2.9
+datadir=/nix/store/z5jbdz0g2ipjpajm1j6s08hf2wi7lg9n-bash-completion-2.9/share
+sysconfdir=/nix/store/z5jbdz0g2ipjpajm1j6s08hf2wi7lg9n-bash-completion-2.9/etc
+
+compatdir=${sysconfdir}/bash_completion.d
+completionsdir=${datadir}/bash-completion/completions
+helpersdir=${datadir}/bash-completion/helpers
 
 Name: bash-completion
 Description: programmable completion for the bash shell
```
