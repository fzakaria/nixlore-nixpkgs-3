From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 15 Dec 2019 20:13:52 +0000
Message-ID: <68035.c565842570@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-565842570
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the hook rewrites already absolute paths. But of course, this PR will only enable this behavior for derivations which opt in.

> if the hook's use proliferates this will be a known convention in NixOS.

What do you mean ?

Regarding desktop-file-edit, nice finding ! Unfortunately, it does not handle several keys (see spectacle's desktop file) nor quoting, so there is little value in using it imo.
