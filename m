From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service_identity: 17.0.0 -> 18.1.0
Date: Tue, 30 Apr 2019 03:43:32 +0000
Message-ID: <60216.r231985339@nixpkgs.nixlore.dev>
In-Reply-To: <60216@nixpkgs.nixlore.dev>
References: <60216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60216#pullrequestreview-231985339
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

looks like the [dependencies changed as well](https://github.com/pyca/service_identity/compare/17.0.0...18.1.0#diff-2eeaed663bd0d25b7e608891384b7298). Can you update them?
```diff
diff --git c/pkgs/development/python-modules/service_identity/default.nix i/pkgs/development/python-modules/service_identity/default.nix
index 93e172a4f60..daa5d117779 100644
--- c/pkgs/development/python-modules/service_identity/default.nix
+++ i/pkgs/development/python-modules/service_identity/default.nix
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    characteristic pyasn1 pyasn1-modules pyopenssl idna attrs
-  ];
+    pyasn1 pyasn1-modules idna attrs cryptography
+  ] ++ lib.optionals (pythonOlder "3.3") [ ipaddress ];
 
   checkInputs = [ pytest ];
   checkPhase = "py.test";
```
besides that, LGTM
