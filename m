From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 12:49:23 +0000
Message-ID: <39596.c384960404@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384960404
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually is a bug, on current master the output contains no policy files at all. 

@jtojnar It looks like 82f626702314928c9c8f4ea309430e3aa0680d57 broke it by: 
```
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "share/polkit-1/actions";
```
And I just  confirmed it is fixed again as part of  #39133 by
```
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "share/polkit-1/actions";
+  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "$(out)/share/polkit-1/actions";
```
With that change the policy file appears again.
