From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code C# Extension cannot find Mono
Date: Thu, 16 Aug 2018 09:18:59 +0000
Message-ID: <44999.c413480776@nixpkgs.nixlore.dev>
In-Reply-To: <44999@nixpkgs.nixlore.dev>
References: <44999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44999#issuecomment-413480776
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is a bit misleading; that Mono binary is likely statically compiled against `/lib/ld-linux.so.2` or so, which does not exist on NixOS due to there not being a system-global `/lib`. The "No such file or directory" error you're seeing therefore refers to the *linker* not being found, rather than the binary itself.

Not sure how this would normally be solved in the context of VS Code, though. For stand-alone statically-compiled binaries, the answer is generally "`patchelf` it", but I don't know if that is practical here.
