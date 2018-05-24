From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: fails to parse newer iostat output
Date: Thu, 24 May 2018 15:25:24 +0000
Message-ID: <40103.c391755962@nixpkgs.nixlore.dev>
In-Reply-To: <40103@nixpkgs.nixlore.dev>
References: <40103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40103#issuecomment-391755962
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense! I worked around it like this on my side:

```
diff --git c/pkgs/tools/networking/dd-agent/default.nix w/pkgs/tools/networking/dd-agent/default.nix
index f9f9a945b54..9cb1e359ce6 100644
--- c/pkgs/tools/networking/dd-agent/default.nix
+++ w/pkgs/tools/networking/dd-agent/default.nix
@@ -66,6 +66,8 @@ in stdenv.mkDerivation rec {
     ln -s $out/agent/dogstatsd.py $out/bin/dogstatsd
     ln -s $out/agent/ddagent.py $out/bin/dd-forwarder

+    sed -i 's/Device:/Device/' $out/agent/checks/system/unix.py
+
     # Move out default conf.d so that /etc/dd-agent/conf.d is used
     mv $out/agent/conf.d $out/agent/conf.d-system
```
