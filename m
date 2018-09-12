From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 12 Sep 2018 13:10:33 +0000
Message-ID: <45950.c420642216@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-420642216
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still building but hopefully these fixes should do it:

* gnome-photos needs newer gegl
* folks needed gobject-introspection setup hook
* gnome-panel suffers from https://gitlab.gnome.org/GNOME/gnome-panel/issues/8
* evolution needs pkg-config variable override
* we have updated libgda to a pre-release version of 6.0 but anjuta requires even newer one that does not exist (versioning scheme is a mess). We should probably pin libgda to 5.0 for now.

---

* anjuta also requires Vala 0.40, we might need to patch it with https://gitlab.gnome.org/GNOME/anjuta/commit/3d2cb92c857b1288aca7d96886cee03714a5f0ff
