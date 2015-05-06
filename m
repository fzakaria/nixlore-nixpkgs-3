From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Wed, 06 May 2015 22:30:02 +0000
Message-ID: <7732.c99630124@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-99630124
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm it is. I should have probably referenced it in the pr itself. I pusted a PR because I didn't see a PR posted from the other and it seems to have gone silent over a month ago. 

After digging @copumpkin is right. this is an isClang issue not an isDarwin issue. However, there doesn't seem to be an isClang option. The other side of that conversation is that libev's configure figures out the correct clang settings when you build outside of nix, but not inside of nix.
