From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Thu, 12 Dec 2019 14:29:59 +0000
Message-ID: <60371.c565029681@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#issuecomment-565029681
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `meta.changelog` is either for humans or for tools processing fresh changes.

Therefore I would set the changelog reference to a list, with the first one being the URL to the online version, and the second being a literal string `''$src/doc/tour-changes.html''`, which is easy for humans to understand and will not be reached by tools as long as the first one is up.

Maybe `"\${src}/doc/tour-changes.html"` is a bit better fallback, no opinion here.
