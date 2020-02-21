From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.httpretty: disable flaky test
Date: Fri, 21 Feb 2020 08:16:47 +0000
Message-ID: <80699.patch.934738dde9a2@nixpkgs.nixlore.dev>
In-Reply-To: <80699@nixpkgs.nixlore.dev>
References: <80699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80699/commits/934738dde9a26d9542183ebe1715fe4a046e9aa3
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted upstream: https://github.com/gabrielfalcao/HTTPretty/issues/376
---
 pkgs/development/python-modules/httpretty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
index 86b8ef13a7ae..79c0fbfcac8a 100644
--- a/pkgs/development/python-modules/httpretty/default.nix
+++ b/pkgs/development/python-modules/httpretty/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
     "tests.functional.test_httplib2.test_callback_response"
     "tests.functional.test_requests.test_streaming_responses"
     "tests.functional.test_httplib2.test_callback_response"
+    "tests.functional.test_requests.test_httpretty_should_allow_adding_and_overwritting_by_kwargs_u2"
   ];
 
   meta = with stdenv.lib; {
