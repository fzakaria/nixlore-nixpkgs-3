From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Mon, 25 Jul 2016 12:43:09 +0000
Message-ID: <15531.c234942276@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-234942276
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought you'd have verified the fix along with the PR. I just tested it on a stable system, and the error I'm getting is `Settings schema 'org.gnome.system.proxy' is not installed`.
That schema is in `gsettings_desktop_schemas`. Adding that to `buildInputs` should solve it.
