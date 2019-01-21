From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin GSettings support
Date: Mon, 21 Jan 2019 03:05:15 +0000
Message-ID: <54007.c455934718@nixpkgs.nixlore.dev>
In-Reply-To: <54007@nixpkgs.nixlore.dev>
References: <54007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54007#issuecomment-455934718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, packages should not depend on dconf (unless they explicitly need libdconf for low-level access). Instead, they should pick up the dconf-based GSettings backend module from the environment (passed by `wrapGAppsHook`). We should probably add the `!isDarwin` condition to all manual `wrapProgram` invocations (or change them to `wrapGAppsHook`).

I am not sure what duplication do you mean but dconf depends on glib so we definitely cannot propagate it from there.
