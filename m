From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 20:24:05 +0000
Message-ID: <30219.c335035635@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335035635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty much standard:

curl has a test suite. Since gnURL is just cURL + namespace collisions removed and some more fixes I can't remember right now (see git log) and Guix builds with tests unless you explicitly tell Guix to not run them.
Currently I build on x86_64 and once all tests pass (which is usually always the case unless they also fail in upstream, curl, release) I tag the commit, run my version of maketgz $version-number, and publish the tarball + signature file.
As gnurl is not yet integrated with the CI of gnunet.org my only way to check out other architectures is to either get input from those with the architectures to report bugs and send patches (hint, hint ;)) and to monitor hydra.gnu.org which is the current CI of Guix.
Right after the release I send the version bump for QA to Guix, which is then getting build on hydra.gnu.org after the patch is merged.
To some extent this is here https://git.krosos.org/gnurl-release-spec/tree/ReleaseProcess and https://git.krosos.org/scripts/tree/sh/make_gnurl_release.sh here displayed.

I'd like to get more automation in there (obviously). We'll soon have the CI situation at gnunet.org figured out (there is a CI at the moment, but we have plans to improve it), and then I'd like to make use of it for gnURL aswell, for a multitude of architectures and systems.
