From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Tue, 25 Dec 2018 22:18:36 +0000
Message-ID: <52859.c449876626@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449876626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the directories in https://github.com/NixOS/nixpkgs/blob/e46ee5e09d702b9d1fbe963de8c0987d82e80540/pkgs/build-support/setup-hooks/multiple-outputs.sh#L74. Should we change it there?

As for the warning, I think it might be useful to retain it. If we want to do something about it, I would prefer patching CMake to show a single warning, something like “Manually-specified variables CMAKE_INSTALL_* flags are commonly registered by GNUInstallDirs module but the project does not include it.” and try to push it upstream.
