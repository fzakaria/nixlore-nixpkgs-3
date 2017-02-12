From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 21:11:49 +0000
Message-ID: <20726.c279249360@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279249360
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it's because we're building openssl with `--no-engine`.  It's there because the steam client is statically linked against a version of openssl with `--no-engine`, and it needs to be ABI compatible.  Perhaps we could remove `--no-engine` from the 64-bit library?  I believe the steam client is still 32-bit?

Edit: here's the bug on steam explaining what's actually happening in the steam client: https://github.com/ValveSoftware/steam-for-linux/issues/4619
