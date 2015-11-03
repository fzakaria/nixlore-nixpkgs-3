From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages without X dependencies
Date: Tue, 03 Nov 2015 20:50:27 +0000
Message-ID: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to install emacsWithPackages without X dependencies?

I have tried the following without success:
- config.environment.noXlibs = true;
- ((emacsWithPackages.override {emacs = emacs24-nox;}) (with emacsPackages; [bbdb]))

Interrestingly, this doesn't pull any X dependencies:
- ((emacsWithPackages.override {emacs = emacs24-nox;}) (with emacsPackages; []))

so is there a way to specify emacs24-nox also for the emacsPackages?

Or could emacsPackages respect the noXlibs config?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10811
