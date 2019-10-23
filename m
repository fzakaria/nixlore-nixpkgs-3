From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv: missing module virtualenv
Date: Wed, 23 Oct 2019 06:41:23 +0000
Message-ID: <71771.c545293281@nixpkgs.nixlore.dev>
In-Reply-To: <71771@nixpkgs.nixlore.dev>
References: <71771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71771#issuecomment-545293281
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without really knowing what I'm doing, I fixed it on my computer by adding `virtualenv` to `PYTHONPATH`, while still keeping rest of the packages out of it as I guess was the intent of #71656 

```diff
diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 1b4815a8687..d0b4e505f8a 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -34,6 +34,10 @@ buildPythonApplication rec {
 
   doCheck = false;
 
+  postInstall = ''
+    wrapProgram $out/bin/pipenv --prefix PYTHONPATH : "$(toPythonPath ${virtualenv})"
+  '';
+
   meta = with lib; {
     description = "Python Development Workflow for Humans";
     license = licenses.mit;
```
