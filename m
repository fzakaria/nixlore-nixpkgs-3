From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin3 not end up on system menu after install
Date: Sun, 09 Jul 2017 17:02:55 +0000
Message-ID: <27067.c313932084@nixpkgs.nixlore.dev>
In-Reply-To: <27067@nixpkgs.nixlore.dev>
References: <27067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27067#issuecomment-313932084
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the .desktop file missing from the build output of the pgadmin package. That's the file some desktop environments (like XFCE) use to create menu entries for applications.

The pgadmin source code tarball does contain the .desktop file, so the issue is definitely in the Nix expression. I'm debugging the build process with nix-env to see what's going on.
