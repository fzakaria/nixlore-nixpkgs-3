From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: 2.067.1 -> 2.070.2
Date: Fri, 06 May 2016 12:16:05 +0000
Message-ID: <15256.c217424803@nixpkgs.nixlore.dev>
In-Reply-To: <15256@nixpkgs.nixlore.dev>
References: <15256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15256#issuecomment-217424803
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've faced this once, but never really finished. Not sure if it is the right approach, but here is what I had in mind:
- Add a derivation (per platform) for the bootstrap compiler
- Use the bootstrap compiler to build the real one.

This way the build should work without any network access needed.
