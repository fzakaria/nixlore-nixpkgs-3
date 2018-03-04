From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Sun, 04 Mar 2018 16:10:58 +0000
Message-ID: <36281.c370240958@nixpkgs.nixlore.dev>
In-Reply-To: <36281@nixpkgs.nixlore.dev>
References: <36281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36281#issuecomment-370240958
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind my comment above - I was wrong, it also works without specifying the path. Not sure why KeePassXC sometimes does not get detected (at least, for me) unless I open the settings dialog, but don't think it's a packaging issue.

BTW, that C++ code looks correct to me - it takes `keepassxc`'s binary path (`QFileInfo(QCoreApplication::applicationFilePath()).absolutePath()`) and deduces `keepass-proxy` path from it assuming both are in the same directory. If "update manifest files" is enabled, package upgrades should work without issues.
