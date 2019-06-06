From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails with recent nightly Cargo
Date: Thu, 06 Jun 2019 07:12:57 +0000
Message-ID: <61618.c499377463@nixpkgs.nixlore.dev>
In-Reply-To: <61618@nixpkgs.nixlore.dev>
References: <61618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61618#issuecomment-499377463
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have temporarilly patched the issue by adding this inside buildRustPackage.
```diff
+  preConfigure = ''
+    export HOME=`mktemp -d`
+  '';
+
```

If it appears that cargo will always need a HOME, and that it cannot be forced to work without it, then this patch could go inside buildRustPackage definition.
