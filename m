From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[RFC]_manual:_rename_to_users_and_contributors_?= =?utf-8?q?manual,_add_some_user_notes_=E2=80=A6?=
Date: Thu, 02 May 2019 19:29:32 +0000
Message-ID: <60682.rc280564135@nixpkgs.nixlore.dev>
In-Reply-To: <60682.rc280263406@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev> <60682.rc280263406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682#discussion_r280564135
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +programs. The simplest way to mitigate this problem is exporting the
> +`LOCALE_ARCHIVE` variable pointing to
> +`${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this
> +is not the default) is the relatively large (a hundred MiB) size of the full
> +set of locales. It is possible to build a custom set of locales by overriding
> +parameters `allLocales` and `locales` of the package.
> +
> +## Unfree software

I don't think rationale should never be explained (there are technical reasons), but I had various non-neutral goals about appearance of that paragraph (I wanted it to be slightly negative and not too prominent — to reflect the attitudes evident in the relevant discussions)

NixOS manual describes the setting in context of NixOS configuration (and it only affects NixOS evaluation there…), Nixpkgs manual should cover the setting in the context of Nixpkgs configuration for use via other means.
