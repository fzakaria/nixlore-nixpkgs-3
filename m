From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmake: Explicitely use bash-style conditional.
Date: Mon, 07 Jul 2014 21:45:42 +0000
Message-ID: <3207.patch.af96d916569e@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207/commits/af96d916569eacb8e7d246f88848c75b53b02fc1
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-v` flag is not a valid flag to `test`. Hence, it is confusing to use
`[`, which is nothing but an alias for `test`. That it works with the builtin
`test` of recent bash versions seems to be an undocumented feature.

The bash-builtin conditionals `[[`, on the other hand, do support the `-v`
flag, which is also well documented in the bash man-page.
---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index abc0b070a764..999a094de9c0 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -47,7 +47,7 @@ cmakeConfigurePhase() {
     eval "$postConfigure"
 }
 
-if [ -z "$dontUseCmakeConfigure" -a ! -v configurePhase ]; then
+if [[ -z "$dontUseCmakeConfigure" && ! -v configurePhase ]]; then
     configurePhase=cmakeConfigurePhase
 fi
 
