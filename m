From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 02 Dec 2019 23:00:23 +0000
Message-ID: <66528.c560830954@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-560830954
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the locale changes that come with a glibc upgrade from 2.27 to 2.28 or higher may impact PostgreSQL users with existing databases. The updated locales affect sort ordering and that can cause incorrect behavior. See: [https://wiki.postgresql.org/wiki/Locale_data_changes](https://wiki.postgresql.org/wiki/Locale_data_changes).
@thoughtpolice @ocharles @danbst @globin
