From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update nixos/tests/ihatemoney.nix
Date: Tue, 17 Sep 2019 16:04:22 +0000
Message-ID: <68973.patch.54b0ab0ac637@nixpkgs.nixlore.dev>
In-Reply-To: <68973@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973/commits/54b0ab0ac63702b9bd7882eb53fd4b202df64949
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Léo Gaspard <github@leo.gaspard.ninja>
---
 nixos/tests/ihatemoney.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ihatemoney.nix b/nixos/tests/ihatemoney.nix
index a2f644e512b7..802aa7362a91 100644
--- a/nixos/tests/ihatemoney.nix
+++ b/nixos/tests/ihatemoney.nix
@@ -34,7 +34,7 @@ in map (backend: makeTest {
       die "wrong project id $return" unless "\"yay\"\n" eq $return;
       my $timestamp = $machine->succeed("stat --printf %Y /var/lib/ihatemoney/secret_key");
       my $owner = $machine->succeed("stat --printf %U:%G /var/lib/ihatemoney/secret_key");
-      die "wrong owership for the secret key: $owner, is uwsgi running as the right user ?" unless $owner eq "ihatemoney:ihatemoney";
+      die "wrong ownership for the secret key: $owner, is uwsgi running as the right user ?" unless $owner eq "ihatemoney:ihatemoney";
       $machine->shutdown();
       $machine->start();
       $machine->waitForOpenPort(8000);
