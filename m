From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: use relative cmake LIBDIR
Date: Sun, 15 Mar 2020 14:38:19 +0000
Message-ID: <82654.c599218668@nixpkgs.nixlore.dev>
In-Reply-To: <82654@nixpkgs.nixlore.dev>
References: <82654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82654#issuecomment-599218668
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate, since it's documented to allow absolute paths: "If the value is not already an absolute path, an absolute path is constructed typically by [...]." (https://cmake.org/cmake/help/v3.16/module/GNUInstallDirs.html).

UPDATE: And there are CMAKE_INSTALL_FULL_\<dir\> variables for getting absolute paths, without having to manually prefix stuff like upstream apparently does unconditionally.
