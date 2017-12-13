From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Wed, 13 Dec 2017 13:35:03 +0000
Message-ID: <32577.c351392552@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-351392552
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp
Could you try removing the QML cache and restarting Plasma? Qt < 5.9.2 has a severe cache invalidation bug; this could be a symptom. Run `rm -fr $HOME/.cache/*/qmlcache` to delete the cache.
