From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Wed, 20 Oct 2021 18:04:17 +0000
Message-ID: <68035.c947910404@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-947910404
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this when encountering #141873 . This hook is pretty useful but unfortunately still blocking after 2yrs.

Personally, I think absolute paths in `Exec=` would be more nix-ify and the desktop item file is not expected to be copied around since they are referring other files, and paths and arguments are highly dependent to a specific version of program, just like why we cannot copy a random ELF file around.

I think we should patch them to absolute path by default, and provide a flag `--relative` for shell function and an environment variable like `PATCH_DESKTOP_FILE_EXEC_RELATIVE` for auto hook in case of relative path is required.
