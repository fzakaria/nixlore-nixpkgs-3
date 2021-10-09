From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Sat, 09 Oct 2021 03:37:35 +0000
Message-ID: <76484.c939217211@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-939217211
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What Atemu said, but some additional information if anyone is interested.

The consensus is the Firefox nix expression should generate its own profiles. Unfortunately, it seems generating our own profiles during a build is tricky for unclear reasons. During profile generation Firefox attempts to spin up a local server, and communicate via an extension. In the python script (build/pgo/profileserver.py) that oversees this process, it hits a wall waiting for Firefox to do something which it never does/fails to do. I have not had the time to dig into this so that is where it stands for now.
