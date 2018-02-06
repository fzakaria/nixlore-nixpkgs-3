From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5: Empty panel displayed
Date: Tue, 06 Feb 2018 17:22:54 +0000
Message-ID: <34051.c363498072@nixpkgs.nixlore.dev>
In-Reply-To: <34051@nixpkgs.nixlore.dev>
References: <34051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34051#issuecomment-363498072
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try removing the cache directory for your user. EG: `rm -rf ~/.cache` IIRC there is an existing issue with old QML caches blocking KDE from loading properly.

To get plasma 5 desktops log:

1. restart
2. log into plasma
3. (wait until failure)
4. `journalctl -b 0 -t xsession`
