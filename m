From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-*,meowlnir: fix updateScript
Date: Mon, 28 Dec 2026 21:18:02 +0000
Message-ID: <607095.r6536613491@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095#pullrequestreview-6536613491
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this supposed to be used?

Reverting mautrix-whatsapp to 26.11 and doing `nix-shell maintainers/scripts/update.nix --argstr package mautrix-whatsapp` gives me the following, insufficient result:

```diff
diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index d1a4aaddee67..8e45268540ce 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -15,7 +15,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-whatsapp";
-  version = "26.11";
+  version = "26.12";
   tag = "v0.2611.0";
 
   src = fetchFromGitHub {
```
