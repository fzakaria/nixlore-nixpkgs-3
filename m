From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Fri, 02 Jun 2017 14:14:57 +0000
Message-ID: <23926.c305800866@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-305800866
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa That's strange, it fails _after_ removing old entries. What does `sudo nix-env --list-generations -p /nix/var/nix/profiles/system` report?

Regarding a need to run `sudo nix-collect-garbage -d` to clean up space -- this is expected, you'd need to indicate that you don't need old kernels by removing profiles that are associated with them.
