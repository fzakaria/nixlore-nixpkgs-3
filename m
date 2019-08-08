From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Thu, 08 Aug 2019 14:55:01 +0000
Message-ID: <65670.c519554143@nixpkgs.nixlore.dev>
In-Reply-To: <65670@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#issuecomment-519554143
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://blogs.gnome.org/mclasen/2019/08/07/pango-1-44-wrap-up/, 1.44.4 should fix the `pango_fc_font_lock_face` issue:

> API changes

> I was a bit overzealous in my attempt to reduce our dependency on freetype when I changed the return type of pango_fc_font_lock_face() to gpointer. This is a harmless change for the C API, but it broke some users of Pango in C++. The next release will have the old return type back.

No word about the private data structures.
