From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Sat, 12 Jan 2019 16:55:26 +0000
Message-ID: <52464.c453762943@nixpkgs.nixlore.dev>
In-Reply-To: <52464@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#issuecomment-453762943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the interpreter to Python 2 (turns out it has about half the startup time compared to Python 3), and got rid of the superfluous output (turns out it was `lndir` complaining about already existing symlinks, I now use a modified symlinkJoin that uses `cp -srf` instead to overwrite them based on `meta.priority`).
