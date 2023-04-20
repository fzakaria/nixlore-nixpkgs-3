From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Thu, 20 Apr 2023 19:44:15 +0000
Message-ID: <41180.c1516857828@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1516857828
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what you wanna do is add some stuff to the binaryReplacements, to replace the find_executable parameters in src/shared/mkfs-util.c (note you'll need to search for `\"`-escaped, and replace with `\\\"`-escaped strings). you'll end up having to rebuild everything that depends on systemd in some specific way, tho, which is quite a drag (makes it so you basically can't use the nixos cache for loads of packages). I'm gonna submit a PR soon that'll comprehensively tackle this issue, hopefully it can be merged for the next time something else important touches the systemd definition (I'm assuming maintainers don't merge stuff for systemd lightly)
