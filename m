From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Mon, 25 Feb 2019 14:39:09 +0000
Message-ID: <55848.c467035066@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-467035066
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isLinux` doesn't seem broad enough in scope — unless you're using ld64 I imagine you always need to have the linker script for static `-lc++` to work.  Maybe `not isDarwin`?  But even so I imagine you could have linkers on Darwin that don't have the `libc++` special-casing.
