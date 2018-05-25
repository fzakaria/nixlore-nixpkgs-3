From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Fri, 25 May 2018 12:57:40 +0000
Message-ID: <41026.c392049743@nixpkgs.nixlore.dev>
In-Reply-To: <41026@nixpkgs.nixlore.dev>
References: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026#issuecomment-392049743
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that is technically true, having Qt applications in both the system environment as well as user environments has its own problems in case they happen to be updated at different times. If you have application A in the system environment that depends on Qt 5.9.2 and application B that depends on Qt 5.9.3 just because they were installed at different times, depending on the load order one of them will stop working.
