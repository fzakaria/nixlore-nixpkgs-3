From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/gnome3: switch to lightdm
Date: Sat, 09 Jun 2018 09:11:43 +0000
Message-ID: <41742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41742
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#41616. The test failed because the the `slim` display manager doesn't start the gnome3 session correctly. Switch it to `lightdm`. (`slim` is unmaintained since 2014 and shouldn't be the default anymore, see #30890. For `gdm` we already have  a separate test `gnome3-gdm`.)

/cc @jtojnar and listed maintainers @domenkozar  @eelco @chaoflow @lethalman 

###### Things done

Test succeeds on local machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41742
base-commit: 61f0c1ce8757d67af4498bf04e2f5f52023027b2
