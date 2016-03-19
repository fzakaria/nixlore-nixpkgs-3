From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 21:54:19 +0000
Message-ID: <14051.c198792728@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051#issuecomment-198792728
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew, I respectfully disagree. Having a global environment variable is _convenient_ for sure, but in my perception it is much nicer to have a system that works correctly _without_ that hidden global state, and IMHO that is exactly what Nix is all about. After all, one could argue that having `/lib/libc.so` would be much easier than linking every program with a library at a custom location, but still that's not what we do. IMHO, the path to the system's mail directory should be an argument to the build expressions of mail related software (with a sensible default) so that we can (a) _see_ and (b) _control_ what paths are being used at build time using a declarative configuration.
