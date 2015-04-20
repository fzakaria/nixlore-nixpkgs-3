From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eclipse: download link does not work
Date: Mon, 20 Apr 2015 06:12:27 +0000
Message-ID: <7469.c94366840@nixpkgs.nixlore.dev>
In-Reply-To: <7469@nixpkgs.nixlore.dev>
References: <7469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7469#issuecomment-94366840
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be a temporal error? Works here:

```
$ nix-build -A eclipses.eclipse_sdk_44.src
these derivations will be built:
  /nix/store/g5a2rnxyf32fc8j4ax1s2536qjn998gs-eclipse-SDK-4.4-linux-gtk-x86_64.tar.gz.drv
building path(s) ‘/nix/store/pcvfxwj2cvhvfqz555i9awpmk357n1l2-eclipse-SDK-4.4-linux-gtk-x86_64.tar.gz’

trying http://archive.eclipse.org/eclipse/downloads/drops4/R-4.4-201406061215/eclipse-SDK-4.4-linux-gtk-x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  196M  100  196M    0     0  5156k      0  0:00:39  0:00:39 --:--:-- 9635kj
/nix/store/pcvfxwj2cvhvfqz555i9awpmk357n1l2-eclipse-SDK-4.4-linux-gtk-x86_64.tar.gz

$ tar -tf /nix/store/pcvfxwj2cvhvfqz555i9awpmk357n1l2-eclipse-SDK-4.4-linux-gtk-x86_64.tar.gz | head
eclipse/
eclipse/configuration/
eclipse/configuration/org.eclipse.equinox.simpleconfigurator/
eclipse/configuration/org.eclipse.update/
eclipse/configuration/org.eclipse.equinox.source/
eclipse/about_files/
eclipse/features/
eclipse/features/org.eclipse.ecf.filetransfer.httpclient4.source.feature_3.8.1.v20140528-1625/
eclipse/features/org.eclipse.ecf.filetransfer.httpclient4.source.feature_3.8.1.v20140528-1625/META-INF/
eclipse/features/org.eclipse.ecf.core.ssl.source.feature_1.0.0.v20140528-1625/
```

(Also tested the 32-bit variant.)

But we might want to switch to the official (mirrored) URLs anyway:

http://wiki.eclipse.org/IT_Infrastructure_Doc#Use_mirror_sites.2Fsee_which_mirrors_are_mirroring_my_files.3F

(We want to use the `r=1&nf=1` args.)
