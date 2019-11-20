From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 00:38:48 +0000
Message-ID: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I discovered a while ago that Nix for nixpkgs simply patches all references of localhost
in our source. As I noted in https://bugs.gnunet.org/view.php?id=5894 

>  This however is not good, because 127.0.0.1 is not a hostname and some usages require the hostname mapping specifically.

My proposal for now is, revert the patching and try to work out with us (and ideally send patches) where we can help you to build and run tests in your restricted environment.

I'm happy to take any ideas from your side, to see what we can work out together.

Cheers,
ng0 / GNUnet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73793
