From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker + Kubernetes = no default bridge, commands fail
Date: Sat, 12 Oct 2019 19:08:24 +0000
Message-ID: <71040.c541353195@nixpkgs.nixlore.dev>
In-Reply-To: <71040@nixpkgs.nixlore.dev>
References: <71040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71040#issuecomment-541353195
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just read the options part of the manual more closely, and fixed one part of my configuration:

```diff
   networking.bridges = {
-    cbr0.interfaces = [];
+    cbr0 = {
+      interfaces = [ "wlo0" ];
+    };
   };
```

That allows my normal internet access to work, but prevents docker and kubernetes from starting. [Here are my `journalctl -xe` logs](https://gist.github.com/jamescostian/1119a54137adcbe170b5962eb772b61f).
