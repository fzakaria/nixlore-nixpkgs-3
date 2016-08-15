From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 22:01:48 +0000
Message-ID: <17501.c239943063@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239943063
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts the suid problem has to be solved by the host OS. In NixOS we generate wrapper programs outside of Nix's purview (e.g., we have `/var/setuid-wrappers/su` which has the correct bits and in turn calls out to the "real" `su` binary). You'd have to do something similar to get suid executables to work in other environments.
