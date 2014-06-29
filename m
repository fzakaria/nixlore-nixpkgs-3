From: "Paul Colomiets" <paul@colomiets.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add `NIX_MYENV_NAME` environment variable in `myEnvFun`
Date: Sun, 29 Jun 2014 12:48:11 +0000
Message-ID: <3127.patch.6f946bbb2a97@nixpkgs.nixlore.dev>
In-Reply-To: <3127@nixpkgs.nixlore.dev>
References: <3127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3127/commits/6f946bbb2a97c64100cb1a7b49c5951537ed6b7c
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/my-env/loadenv.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
index 6752d1c03b5f..a162f8b853ac 100644
--- a/pkgs/misc/my-env/loadenv.sh
+++ b/pkgs/misc/my-env/loadenv.sh
@@ -6,6 +6,7 @@ source @myenvpath@
 
 PATH="$PATH:$OLDPATH"
 export PS1="\n@name@:[\u@\h:\w]\$ "
+export NIX_MYENV_NAME="@name@"
 export buildInputs
 export NIX_STRIP_DEBUG=0
 export TZ="$OLDTZ"
