From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Fri, 26 Jul 2019 15:52:02 +0000
Message-ID: <54485.c515505892@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-515505892
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nixpkgs on a non nixos operating system and having various problems due to locales (including crashes using boost::filesystem). My workaround is to undo part of this PR and enable all locales by commenting out the `SUPPORTED-LOCALES=` line.  It's a bit of a shame I have to hack the nix file for glibc to do this. Could we restore an option to have all locales?

I know I could set LOCALE_ARCHIVE=... but that's impure and makes things flaky when e.g. running jobs that don't source my bashrc.

Happy to open a separate issue to track the idea.
