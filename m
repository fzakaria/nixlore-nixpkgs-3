From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: doesn't read ~/.config/dunst/dunstrc
Date: Fri, 03 Nov 2017 17:59:10 +0000
Message-ID: <5222.c341781317@nixpkgs.nixlore.dev>
In-Reply-To: <5222@nixpkgs.nixlore.dev>
References: <5222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5222#issuecomment-341781317
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Would be better to tweak `xdgConfigOpen` somehow to fallback to $out/share or to add an additional fallback to $out/share/dunst/dunstrc, because now it just does not use it's own default settings, which is just the opposite bug.
