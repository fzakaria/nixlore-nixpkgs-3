From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pywb: init at 2.1.0; init pythonPackages.{warcio, surt, portalocker, certauth, wsgiprox, py3amf, redis_2, lupa, fakeredis}
Date: Tue, 25 Dec 2018 14:20:43 +0000
Message-ID: <52814.r187795001@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814#pullrequestreview-187795001
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While fakeredis doesn't support the redis-py 3 interface, redis-py is supposedly backwards-compatible and so it can still be used with redis-py 3 to test the 2 interface. It's a bit unfortunate that they block this through `install_requires`. Using the following patch we don't need `redis_2`.
```
diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 83363a9a959..7e5a119ad1e 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , lupa
 , pytest
-, redis_2
+, redis
 , nose
 }:
 
@@ -16,7 +16,11 @@ buildPythonPackage rec {
     sha256 = "005gnzj8lffz6hv5ii980gv8ffsiilqijdifyrz7lnms0c1852ms";
   };
 
-  propagatedBuildInputs = [ lupa redis_2 ];
+  postPatch = ''
+    substituteInPlace setup.py --replace "redis<3" "redis"
+  '';
+
+  propagatedBuildInputs = [ lupa redis ];
 
   checkInputs = [ pytest nose ];
 
@@ -24,7 +28,7 @@ buildPythonPackage rec {
   # `RuntimeError: dictionary changed size during iteration`
   # https://github.com/jamesls/fakeredis/issues/230
   checkPhase = ''
-    py.test -v -k "not test_pubsub_run_in_thread"
+    py.test -v -k "not test_pubsub_run_in_thread and not test_pipeline_as_context_manager"
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pywb/default.nix b/pkgs/development/python-modules/pywb/default.nix
index e4a7e6f5980..d70eb1d7266 100644
--- a/pkgs/development/python-modules/pywb/default.nix
+++ b/pkgs/development/python-modules/pywb/default.nix
@@ -14,7 +14,7 @@
 , pyamf
 , pytest
 , pyyaml
-, redis_2
+, redis
 , requests
 , six
 , surt
@@ -95,7 +95,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    brotlipy chardet gevent jinja2 portalocker pytest pyyaml redis_2 requests
+    brotlipy chardet gevent jinja2 portalocker pytest pyyaml redis requests
     six surt warcio webassets webencodings werkzeug wsgiprox
     (if isPy3k then py3amf else pyamf)
   ];

```
