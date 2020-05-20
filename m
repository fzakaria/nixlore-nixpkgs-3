From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editorconfig.yml: suppress curl output
Date: Wed, 20 May 2020 22:18:27 +0000
Message-ID: <88464.patch.05f926960243@nixpkgs.nixlore.dev>
In-Reply-To: <88464@nixpkgs.nixlore.dev>
References: <88464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88464/commits/05f926960243fc6cf781b41233ce6847c35922f3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 59bf0fe806ec..9e8a1bd97db9 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -17,6 +17,6 @@ jobs:
         OS: "linux"
         ARCH: "amd64"
       run: |
-        curl -O -L -C - https://github.com/editorconfig-checker/editorconfig-checker/releases/download/$VERSION/ec-$OS-$ARCH.tar.gz && \
+        curl -sSf -O -L -C - https://github.com/editorconfig-checker/editorconfig-checker/releases/download/$VERSION/ec-$OS-$ARCH.tar.gz && \
         tar xzf ec-$OS-$ARCH.tar.gz && \
         ./bin/ec-$OS-$ARCH -disable-indentation ${{ env.GIT_DIFF }}
