From: "Guillaume Koenig" <guillaume.koenig@scmfrance.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: add dnspython dependency
Date: Tue, 25 Oct 2016 17:46:53 +0000
Message-ID: <19867.patch.43a91b2598be@nixpkgs.nixlore.dev>
In-Reply-To: <19867@nixpkgs.nixlore.dev>
References: <19867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19867/commits/43a91b2598be581130ecf9f09a03b5c934c4c6e9
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is required to use the lookup plugging for performing
dns lookups.

http://docs.ansible.com/ansible/playbooks_lookups.html#the-dns-lookup-dig
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eedd24d17417..91078e7f905d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -877,7 +877,7 @@ in modules // {
 
     propagatedBuildInputs = with self; [
       pycrypto paramiko jinja2 pyyaml httplib2 boto six
-      netaddr
+      netaddr dns
     ] ++ optional windowsSupport pywinrm;
 
     meta = {
@@ -914,7 +914,7 @@ in modules // {
 
     propagatedBuildInputs = with self; [
       pycrypto paramiko jinja2 pyyaml httplib2 boto six readline
-      netaddr
+      netaddr dns
     ] ++ optional windowsSupport pywinrm;
 
     meta = with stdenv.lib; {
