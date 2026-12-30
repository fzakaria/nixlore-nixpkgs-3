From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-agent: fix `checkPhase` on sandboxed Darwin
Date: Wed, 30 Dec 2026 04:58:43 +0000
Message-ID: <609282.patch.5ee6e8dc4d40@nixpkgs.nixlore.dev>
In-Reply-To: <609282@nixpkgs.nixlore.dev>
References: <609282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609282/commits/5ee6e8dc4d40b5a42ed9690ff458d3614be01b32
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access [1]:

--- FAIL: TestLogin/4.3.7 (0.01s)
    main_test.go:210: listen tcp 127.0.0.1:0: bind: operation not permitted

[1]: https://gist.github.com/al3xtjames/0db027063f24b4e95c10dec751045fce
---
 pkgs/by-name/yu/yubikey-agent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
index 6cab3d545722..f59c333beeec 100644
--- a/pkgs/by-name/yu/yubikey-agent/package.nix
+++ b/pkgs/by-name/yu/yubikey-agent/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
+  __darwinAllowLocalNetworking = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/systemd/user
     substitute contrib/systemd/user/yubikey-agent.service $out/lib/systemd/user/yubikey-agent.service \
