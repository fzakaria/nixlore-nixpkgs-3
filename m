From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport google-chrome and chromium to release-17.03
Date: Mon, 21 Aug 2017 14:55:29 +0000
Message-ID: <28389.c323765150@nixpkgs.nixlore.dev>
In-Reply-To: <28389@nixpkgs.nixlore.dev>
References: <28389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28389#issuecomment-323765150
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, thanks for taking this on.

The `chromium: add build flags and system libs` commit should not be necessary for a successful build. Since this is going to stable, consider dropping that commit (instead of adding it two times ;-) )

I don't know about `chromium: Allow to put extensions in system path`, but #28170 seems to do without it. Overall, #28170 seems to be more minimal and focussed, which is what we are looking for in stable. Also, it's over a week older.
