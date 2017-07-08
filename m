From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Sat, 08 Jul 2017 17:28:57 +0000
Message-ID: <27195.c313869673@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313869673
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised at how strongly you seem to feel about this, @0xABAB. To be frank, all we needed here was a quick hack anyway.

Right now, because it was easy to implement and it works, we are **using an oh-my-fish plugin to run that script with `bash`, monitor environment changes, and then reproduce them in fish**. Why is that not your major concern, if you're so worried about fish initialization being fast and sensible?

So the fact that we use `fenv` for this purpose is already a hack. And this matter of unappealing warning messages which appear once per login shell (and not for child shells) is entirely cosmetic. If you want to make an improvement to `fish` initialization which replaces all this ugliness with something much more sane, I suggest you look into NixOS' `config.system.build.setEnvironment`, the POSIX (or at least non-fishy; it may contain bashisms, whatever) shell script which sets up NixOS environments during shell initialization, and create a fish-based companion script which is written to avoid these expected error messages and add that to NixOS. If you do that, we can drop our dependency on `fenv` entirely for setting up the basic Nix environment (we may still want it so that the global NixOS options relating to shell initialization can (ideally optionally, imo) affect fish users (and there we might not want to suppress these warnings by default).

Your advice could use some perspective as well as some tact, my friend.
