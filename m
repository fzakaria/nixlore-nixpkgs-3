From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitLab does not know how to unpack source
Date: Fri, 02 Aug 2019 20:08:06 +0000
Message-ID: <65796.c517829019@nixpkgs.nixlore.dev>
In-Reply-To: <65796@nixpkgs.nixlore.dev>
References: <65796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65796#issuecomment-517829019
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with the archiving api of GitLab. See: https://github.com/NixOS/nixpkgs/issues/48215 https://gitlab.com/gitlab-org/gitlab-ce/issues/38537. As a workaround can you try the following?
```diff
--- /tmp/orig.nix	2019-08-02 15:02:03.000000000 -0500
+++ /tmp/new.nix	2019-08-02 15:02:44.000000000 -0500
@@ -2,6 +2,6 @@
   domain = "salsa.debian.org";
   owner = "games-team";
   repo = "xteddy";
-  rev = "debian/${version}";
+  rev = "debian%2F${version}"; # %2F = urlquote("/")
   sha256 = "0rm7w78d6qajq4fvi4agyqm0c70f3c1i0cy2jdb6kqql2k8w78qy";
 }
```
