From: "Krzysztof Janosz" <janosz.krzysztof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: add share dir to pathsToLink
Date: Tue, 17 Jan 2017 20:59:49 +0000
Message-ID: <21957.patch.381aaebe3e01@nixpkgs.nixlore.dev>
In-Reply-To: <21957@nixpkgs.nixlore.dev>
References: <21957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21957/commits/381aaebe3e01a4bd7deb79a1ed0f6a34804eaec8
X-GitHub-Login: kjanosz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oh-my-zsh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
index 8ae11e7e75c8..a50b79c251bc 100644
--- a/pkgs/shells/oh-my-zsh/default.nix
+++ b/pkgs/shells/oh-my-zsh/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "1adgj0p4c8aq9rpkv33k8ra69922vfkjw63b666i66v6zr0s8znp";
   };
 
+  environment.pathsToLink = [ "/share/oh-my-zsh" ];
+
   phases = "installPhase";
 
   installPhase = ''
