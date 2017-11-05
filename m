From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.hplipWithPlugin: url is no longer correct
Date: Sun, 05 Nov 2017 00:58:00 +0000
Message-ID: <31262.c341941251@nixpkgs.nixlore.dev>
In-Reply-To: <31262@nixpkgs.nixlore.dev>
References: <31262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31262#issuecomment-341941251
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this retrieves the right file, but the build fails because the `plugin_tmp` dir in the postInstall script doesn't exist.

```diff
   plugin = fetchurl {
-    url = "http://hplipopensource.com/hplip-web/plugin/${name}-plugin.run";
-    sha256 = "10z8vzwcwmwni7s4j9xp0fa7l4lwrhl4kp450dga3fj0cck1gxwq";
+    url = "mirror://sourceforge/hplip/${name}.run";
+    sha256 = "1hvv6m4yc7lsw6d0zing091qrr9ihagv4ir58mdif5w0aixks5yw";
   };
```
