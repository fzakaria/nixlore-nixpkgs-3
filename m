From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 22:33:02 +0000
Message-ID: <50855.c440453221@nixpkgs.nixlore.dev>
In-Reply-To: <50855@nixpkgs.nixlore.dev>
References: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-440453221
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, `nautilus-sendto` has somehow the variable set:

```
unpacking sources
unpacking source archive /nix/store/4aj92q4ai50y1alfk8iwjjln0j8haf17-nautilus-sendto-3.8.6.tar.xz
source root is nautilus-sendto-3.8.6
setting SOURCE_DATE_EPOCH to timestamp 1502278258 of file nautilus-sendto-3.8.6/src/nautilus-sendto.metainfo.xml.in
patching sources
configuring
preConfigure=env | grep GETTEXTDATADIRS
GETTEXTDATADIRS=/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/y1g563q2gsk1s9ivn4svc9wfyhn0p8y1-gtk+3-3.24.1/share/gettext:/nix/store/3sy9kxsywhld7qdliwmqwbxaaa38364h-appstream-glib-0.7.14/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/y1g563q2gsk1s9ivn4svc9wfyhn0p8y1-gtk+3-3.24.1/share/gettext:/nix/store/3sy9kxsywhld7qdliwmqwbxaaa38364h-appstream-glib-0.7.14/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext
GETTEXTDATADIRS_FOR_BUILD=/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/y1g563q2gsk1s9ivn4svc9wfyhn0p8y1-gtk+3-3.24.1/share/gettext:/nix/store/3sy9kxsywhld7qdliwmqwbxaaa38364h-appstream-glib-0.7.14/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/y1g563q2gsk1s9ivn4svc9wfyhn0p8y1-gtk+3-3.24.1/share/gettext:/nix/store/3sy9kxsywhld7qdliwmqwbxaaa38364h-appstream-glib-0.7.14/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext:/nix/store/y1g563q2gsk1s9ivn4svc9wfyhn0p8y1-gtk+3-3.24.1/share/gettext:/nix/store/3sy9kxsywhld7qdliwmqwbxaaa38364h-appstream-glib-0.7.14/share/gettext:/nix/store/m7qkvrfxjfz68nqc4bywjg2nkazlml2b-gettext-0.19.8.1/share/gettext:/nix/store/b6l82p13kmn3bjcx1kan4l1vn3bd271w-glib-2.58.1/share/gettext
```
