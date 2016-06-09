From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mktexpk: Cannot find mktex.opt; check your installation
Date: Thu, 09 Jun 2016 11:27:10 +0000
Message-ID: <16088.c224868233@nixpkgs.nixlore.dev>
In-Reply-To: <16088@nixpkgs.nixlore.dev>
References: <16088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16088#issuecomment-224868233
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can provide at least _some_ insight.

After a `git bisect` on my paper, I found out this change introduced the error:
``` patch
index dffb3bd..320751c 100644
--- a/paper/src/appendix.tex
+++ b/paper/src/appendix.tex
@@ -92,6 +92,29 @@
     ]
     {src/code/install-nix-nixops.sh}

+    \lstinputlisting[
+        language=bash,
+        caption={Vorbereitung der \ac{VM}s auf einen Deploymentvorgang mit Nix,
+            Disnix und Dysnomia},
+        label={lst:szenario:manvm:nix:prepare}
+    ]
+    {src/code/managed_vm/prepare-instances.sh}
+
+    \lstinputlisting[
+        language=bash,
+        caption={Vorbereitung der Master-\ac{VM} auf einen Deploymentvorgang mit
+            Nix, Disnix und Dysnomia},
+        label={lst:szenario:manvm:nix:prepare:master}
+    ]
+    {src/code/managed_vm/prepare-master.sh}
+
+    \lstinputlisting[
+        language=bash,
+        caption={Vorbereitung der Slave-\ac{VM}s auf einen Deploymentvorgang mit
+            Nix, Disnix und Dysnomia},
+        label={lst:szenario:manvm:nix:prepare:slave}
+    ]
+    {src/code/managed_vm/prepare-slave.sh}

 \end{appendix}

```
---

The referenced files are:

---

`src/code/managed_vm/prepare-instances.sh`:
``` bash
#!/usr/bin/env bash

apt-get update -y
apt-get upgrade -y
apt-get install curl -y
curl https://nixos.org/nix/install | sh
. /home/clouduser/.nix-profile/etc/profile.d/nix.sh
```
---

`src/code/managed_vm/prepare-master.sh`:
``` bash
#!/usr/bin/env bash

nix-env -iA nixpkgs.disnix
```
---

`src/code/managed_vm/prepare-slave.sh`:
``` bash
#!/usr/bin/env bash

nix-env -i $(nix-build -E 'with import <nixpkgs> {}; dysnomia.override { jobTemplate = "direct"; }')
nix-env -i disnix
cp /nix/store/94vaham9y85vvx99sk41wa8d1zs1yg03-disnix-0.5/etc/dbus-1/system.d/disnix.conf .
sed -i 's/="root"/="clouduser"/' disnix.conf
sudo mv disnix.conf /etc/dbus-1/system.d/
sudo mkdir -p /var/log/disnix
sudo chown clouduser:users /var/log/disnix/
sudo groupadd disnix
sudo usermod -a -G disnix clouduser
mv ~/.bashrc ~/.bashrc.backup
echo ". /home/clouduser/.nix-profile/etc/profile.d/nix.sh" > ~/.bashrc
cat ~/.bashrc.backup >> ~/.bashrc
echo "export PATH=/nix/var/nix/profiles/disnix/default/bin:$PATH" >> ~/.bashrc
disnix-service
```
---

Maybe someone can use this to reproduce the issue... I'm not sure..

---

Edit: Some more investigation shows that the third code listing is the problem. I assume now, this is my fault and not an issue with nixpkgs. Therefor I'll close this issue.
