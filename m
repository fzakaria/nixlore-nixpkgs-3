From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Wed, 05 Oct 2016 18:29:27 +0000
Message-ID: <12335.c251758897@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-251758897
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage)

Similar issue with Guix on a Fedora host: http://debbugs.gnu.org/cgi/bugreport.cgi?bug=19780#115

The culprit is likely that your Emacs is linked against Nix' glibc, but is loading a libnss_sss.so linked to the system's glibc. Running nscd on the system works around this problem, and I'm not seeing an obvious way to fix this in the Nix package without resorting to LD_PRELOAD hacks.
