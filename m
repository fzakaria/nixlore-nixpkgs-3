From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Sun, 28 Jun 2015 06:24:09 +0000
Message-ID: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've posted a comment at https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116205862.

But long story short, I need to first start `gpg-agent`, and then _after_ X is loaded and ready, execute `gpg-connect-agent updatestartuptty /bye` once upon login.

The workaround is to invoke the `gpg-connect-agent` command manually or in my own script somewhere (and do some check like "did this command already run? if so, skip"), but the problem seems easily avoidable and suited to the concept of X logins.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8538
