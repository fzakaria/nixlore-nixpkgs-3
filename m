From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Fri, 09 Dec 2016 16:38:16 +0000
Message-ID: <20886.c266059358@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-266059358
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal:
1. Add switch to test configurations to prevent it from setting IP addresses on network devices.
1. Check switching of configurations at test runtime.
1. Add "$machine.switchToConfiguration()" to perl test system to make it more convenient.
1. Maybe change "$machine.start()" to start with minimal default configuration and then switch to intended configuration. This could break a lot of tests. But well, thats what it will show.
