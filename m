From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Fri, 08 Feb 2019 17:42:31 +0000
Message-ID: <54976.c461885437@nixpkgs.nixlore.dev>
In-Reply-To: <54976@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#issuecomment-461885437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
index 0abf1508113..7e16d7f5859 100644
--- a/pkgs/development/python-modules/msrest/default.nix
+++ b/pkgs/development/python-modules/msrest/default.nix
@@ -1,5 +1,9 @@
 { lib, buildPythonPackage, fetchFromGitHub
-, isodate, requests, requests_oauthlib }:
+, pythonOlder, pythonAtLeast, isPy3k
+, requests, requests_oauthlib, isodate, certifi
+, enum34, typing, aiohttp, aiodns
+, pytest, httpretty, mock
+}:
 
 buildPythonPackage rec {
   pname = "msrest";
@@ -12,14 +16,20 @@ buildPythonPackage rec {
     sha256 = "0ilrc06qq0dw4qqzq1dq2vs6nymc39h19w52dwcyawwfalalnjzi";
   };
 
-  propagatedBuildInputs = [ isodate requests requests_oauthlib ];
+  propagatedBuildInputs = [ requests requests_oauthlib isodate certifi ]
+    ++ lib.optional (pythonOlder "3.4") enum34
+    ++ lib.optional (pythonOlder "3.5") typing
+    ++ lib.optionals (pythonAtLeast "3.5") [ aiohttp aiodns ];
 
-  # TypeError: async_poller() missing 4 required positional arguments: 'client',
-  # 'initial_response', 'deserialization_callback', and 'polling_method'
-  doCheck = false;
+  checkInputs = [ pytest httpretty ]
+    ++ lib.optional (!isPy3k) mock;
+
+  checkPhase = ''
+    pytest tests/
+  '';
 
   meta = with lib; {
-    description = "Microsoft wrapper around requests";
+    description = "AutoRest swagger generator Python client runtime";
     homepage = https://github.com/Azure/msrest-for-python;
     maintainers = with maintainers; [ peterromfeldhk ];
     license = licenses.mit;
```
There are still some errors I'll leave to you but that was not very difficult to do.

Also, I found out you didn't add the dependencies for older Python versions: https://github.com/Azure/msrest-for-python/blob/master/setup.py#L57-L58. Please check this for future and existing PRs.

Their setup.py features a description we can use: https://github.com/Azure/msrest-for-python/blob/master/setup.py#L36.

Finally, please make separate commits as I requested and fix the eval failure detected by ofborg: https://gist.github.com/GrahamcOfBorg/e76145b890e5d2a14ea9b2bfe84c6882
