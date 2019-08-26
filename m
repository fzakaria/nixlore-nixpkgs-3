From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Mon, 26 Aug 2019 18:07:25 +0000
Message-ID: <60157.c524965720@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-524965720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround atm would be:
```diff
with import <nixpkgs> {};
stdenv.mkDerivation {
   name = "test";
   src = fetchzip {
      name = "cs2d.zip";
-      url = "http://www.unrealsoftware.de/get.php?get=cs2d_1008_win.zip&p=1&cid=1266";
+      url = "http://www.unrealsoftware.de/get.php?get=cs2d_1008_win.zip&p=1&cid=1266#cs2d.zip";
      sha256 = "1g66635m8zfsxdmg95c1xz72s6pam9w1myrjwk4dnw697dhpir1p";
      };
}
```
