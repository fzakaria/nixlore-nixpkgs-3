From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Mon, 09 Apr 2018 13:23:51 +0000
Message-ID: <38566.c379750124@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379750124
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+      wrapProgram "$prog" --set JUPYTERLAB_DIR $out/share/jupyter/lab
+    done
+  '';
+
```

Wrappers are already created by `buildPython*`. There is a flag for `buildPython*` to add more things to the wrappers. `makeWrapper` is also already part of the `nativeBuildInputs`.
