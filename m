From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Mon, 02 Sep 2019 14:14:03 +0000
Message-ID: <66390.c527162973@nixpkgs.nixlore.dev>
In-Reply-To: <66390@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#issuecomment-527162973
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there are two flags to pass to the C compiler/preprocessor, into which I want a C string, [hence](https://interest.qt-project.narkive.com/X4rxEe5W/defining-a-string-in-qmake-command-line#post10) I need to enclose the path in double-quotes. Make calls the C compiler in a shell, so I need to escape the double-quotes hence (\"). The shell calling `qmake` does backslash expansion hence (\\\"); Nix strings do backslash expansion hence (\\\\\\\").
