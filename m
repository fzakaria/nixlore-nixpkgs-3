From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_django:_make_all_django_addon_packages_depend_on_ge?= =?utf-8?q?neric_"django",_al=E2=80=A6?=
Date: Sat, 25 Jul 2015 15:58:50 +0000
Message-ID: <8986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8986
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…lowing end-user-packages to specify django versions where needed

The logic behind this is that users of django addon libraries (developers) will already
have a django version in mind when requesting a package - depending on a generic "django"
will allow them to control this with some override tricks. End-user-packages will have
specific django version requirements of their own, so it's fine to allow these to restrict
themselves. django_tagging and django_evolution have internal users declaring requirements
on specific django versions, so these have been made overridable.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8986
base-commit: 51db26ee030d108cdcc7881264636829c7f944bc
