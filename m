From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next]: Fix qt3/4 breakage
Date: Mon, 13 Aug 2018 16:40:45 +0000
Message-ID: <44988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44988
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

eeb9837beba38e0f5c5e26357e478f74a7f6bc7c introduced some bugs:

- qt-4: Pass the correct configureFlags, in particular `mk` should prepend `no-`
  when `cond` is false.

- qt-3: simply revert the changes

###### Things done

Built qt3.

Built qt48Full and checked that qt48 and qt48Full gets the same flags as before eeb9837beba38e0f5c5e26357e478f74a7f6bc7c.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44988
base-commit: ed45e731c240196d4ae1717fe0990c2299bd9026
