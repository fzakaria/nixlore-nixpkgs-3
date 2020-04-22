From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/using/overlays.xml: update LD_LIBRARY_PATH example
Date: Wed, 22 Apr 2020 17:46:08 +0000
Message-ID: <85799.patch.480a55a6b695@nixpkgs.nixlore.dev>
In-Reply-To: <85799@nixpkgs.nixlore.dev>
References: <85799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85799/commits/480a55a6b695939a2e8b1cadc3205080a404c814
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/overlays.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
index ada9ab389328..3fa68e32a3c5 100644
--- a/doc/using/overlays.xml
+++ b/doc/using/overlays.xml
@@ -220,7 +220,7 @@ self: super:
        liblapack.so.3. For instance:
      </para>
      <programlisting>
-$ LD_LIBRARY_PATH=$(nix-build -A mkl):$LD_LIBRARY_PATH nix-shell -p octave --run octave
+$ LD_LIBRARY_PATH=$(nix-build -A mkl)/lib:$LD_LIBRARY_PATH nix-shell -p octave --run octave
      </programlisting>
      <para>
        Intel MKL requires an <literal>openmp</literal> implementation
