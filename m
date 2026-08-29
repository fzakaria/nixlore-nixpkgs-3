From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Sat, 29 Aug 2026 20:59:57 +0000
Message-ID: <555921.c5464853713@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#issuecomment-5464853713
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829205957.dNiMK_wGWEeHfoStOPKn4pz0GHd1fEVv_mXtyMA-8lg@z>

> trying to solve url handling for SSO (google, github) ~currently works through mail code, still testing rest~ works

I've created 2 upstream PRs which should help with this:

1. https://github.com/pingdotgg/t3code/pull/8668
2. https://github.com/pingdotgg/t3code/pull/8673

You would then set `T3CODE_DESKTOP_EXECUTABLE` to `$out/bin/t3code-desktop` in the t3code-desktop wrapper.

EDIT: oh, and you also have to wrap `t3code-desktop` with `xdg-utils` and `desktop-file-utils`.
