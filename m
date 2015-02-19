From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 22:44:04 +0000
Message-ID: <6447.c75154856@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-75154856
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope! It's that people write things like `grep foo` or `readlink -f` all the time in nix-managed scripts, and if those scripts ever get persisted and used outside of a nix build, that will cause potential breakage. It would just be nice to have a systematic way to avoid this, even if the particular instances are easy to fix.
