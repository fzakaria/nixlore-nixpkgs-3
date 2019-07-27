From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 27 Jul 2019 22:19:50 +0000
Message-ID: <65360.c515717435@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515717435
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional CAs added through `security.pki.certificates` cannot be found if we specify to use `${cacert}/etc/ssl/certs/ca-bundle.crt` instead of the `/etc/ssl/certs/ca-bundle.crt`. At least that was the case about three years ago, it might have changed. If it has, then I am for the self-contained within nixpkgs option.

> it looks like the framebuffer interface just stops loading resources on SSL failure

Considering the documentation for it states, ["The framebuffer frontend is not a replacement for full native ports. It lacks functionality and flexibility compared to such implementations."](https://ci.netsurf-browser.org/jenkins/view/Categorized/job/docs-netsurf/doxygen/md_docs_using-framebuffer.html) How it acts versus how the GTK version acts might be purposeful design decisions though this is speculation on my part. Probably best to talk to upstream about it.
