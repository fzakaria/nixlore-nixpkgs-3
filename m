From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipit: hicolor_icon_theme dependency
Date: Wed, 26 Oct 2016 23:42:31 +0000
Message-ID: <19543.c256508431@nixpkgs.nixlore.dev>
In-Reply-To: <19543@nixpkgs.nixlore.dev>
References: <19543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19543#issuecomment-256508431
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is how clipit loads its icon with [gtk_status_icon_new_from_icon_name](https://github.com/CristianHenzel/ClipIt/blob/a8de309ee006003ab3545d9abbe8c017a7400e62/src/main.c#L833).
You could try to make it works somehow (dunno how) or patch it to use https://github.com/CristianHenzel/ClipIt/blob/a8de309ee006003ab3545d9abbe8c017a7400e62/data/clipit-trayicon.svg from nix store.
