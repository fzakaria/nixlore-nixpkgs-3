From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympa: fix static_content copy
Date: Tue, 29 Dec 2026 17:34:15 +0000
Message-ID: <565203.r6548798594@nixpkgs.nixlore.dev>
In-Reply-To: <565203@nixpkgs.nixlore.dev>
References: <565203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565203#pullrequestreview-6548798594
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm the bug on `master` and that the PR fixes it.

I also tried a pair of `R` and `C` rules for each packaged directory, but that list would need an update whenever Sympa adds one. I think the approach in this PR is better.

Here is a regression test that fails on `master` and passes with your change. Feel free to add it to this PR:

```diff
diff --git a/nixos/tests/sympa.nix b/nixos/tests/sympa.nix
index 2d95497a3891..a57c16cbaeeb 100644
--- a/nixos/tests/sympa.nix
+++ b/nixos/tests/sympa.nix
@@ -32,5 +32,13 @@
     assert "Mailing lists service" in machine.succeed(
         "curl --fail --insecure -L http://localhost/"
     )
+
+    with subtest("Packaged static content is refreshed without deleting pictures"):
+        static_content = "/var/lib/sympa/static_content"
+        machine.succeed(f"echo outdated > {static_content}/js/sympa.js")
+        machine.succeed(f"touch {static_content}/pictures/uploaded.png")
+        machine.succeed("systemctl restart systemd-tmpfiles-resetup.service")
+        machine.succeed(f"cmp {static_content}/js/sympa.js ${pkgs.sympa}/var/lib/sympa/static_content/js/sympa.js")
+        machine.succeed(f"test -e {static_content}/pictures/uploaded.png")
   '';
 }
```

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
