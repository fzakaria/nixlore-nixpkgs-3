From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mercurial: Adding hg-git breaks builds on darwin
Date: Thu, 09 Jul 2015 21:45:35 +0000
Message-ID: <8728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8728
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

922c5550154a3d6c518279835161757cc1c3a941

This commit breaks anything that uses Mercurial on darwin. With the addition of the `pythonPackages.dulwich` package the `pythonPackages.gevent` package is also brought in. With no support for darwin enabled in the gevent package, this causes Mercurial to not build. I would recommend rolling back this commit and keeping hg-git as a separate package, not tied to mercurial itself, if possible, or making the hg-git and dulwich packages only included in the mercurialFull package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8728
