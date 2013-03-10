From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox seems to have a runtime dependency on "which"
Date: Sun, 10 Mar 2013 10:59:54 +0000
Message-ID: <267.c14679471@nixpkgs.nixlore.dev>
In-Reply-To: <267@nixpkgs.nixlore.dev>
References: <267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267#issuecomment-14679471
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I don't quite get your argument. What/why is (it) not worth it?

If I understand this correctly, when a script (or program) calls "which" in NixOS (using PATH lookup) we must 1) put "which" in buildInput and replace calls to "which" with ${pkgs.which}/bin/which or 2) we replace "which" with something already there, such as "command -v" (all POSIX shells must have this). Solution 1 adds another dependency, solution 2 does not.
