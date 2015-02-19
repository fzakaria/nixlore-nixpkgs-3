From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 22:20:11 +0000
Message-ID: <6447.c75150897@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-75150897
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, @copumpkin is right, I didn't notice we were talking about a shell script instead of inline shell in a nix file.

To the broader issue, I think it would be a good practice to use absolute paths pointing to nix-owned binaries, at least when dealing with non-standard flags. I remember a discussion about this a few months ago (incidentally also prompted by `readlink`).
