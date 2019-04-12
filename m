From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] update.nix: use ThreadPoolExecutor
Date: Fri, 12 Apr 2019 19:26:23 +0000
Message-ID: <59372.patch.5adbeb13c5ae@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372/commits/5adbeb13c5ae590ea31bf5599c54b9b604edc380
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why I chose ProcessPoolExecutor in the first place.
---
 maintainers/scripts/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index eb7d0ef2647b..b9e17736bed3 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -31,7 +31,7 @@ def main(max_workers, keep_going, packages):
         eprint()
         eprint('Running update for:')
 
-        with concurrent.futures.ProcessPoolExecutor(max_workers=max_workers) as executor:
+        with concurrent.futures.ThreadPoolExecutor(max_workers=max_workers) as executor:
             for package in packages:
                 updates[executor.submit(run_update_script, package)] = package
 
