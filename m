From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double quoting in program wrappers
Date: Tue, 09 Jan 2018 01:29:48 +0000
Message-ID: <33625.c356151086@nixpkgs.nixlore.dev>
In-Reply-To: <33625@nixpkgs.nixlore.dev>
References: <33625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33625#issuecomment-356151086
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On closer look I forgot to account for empty variables when it comes to double double quotes, e.g. `export FOO=""` (with nothing else on the line). Excluding these that only leaves us with old Mercurial derivations, so that was all a bit of a red herring.

For `'"` I have wrapper scripts brought by `mercurialFull` and `neovim`.
