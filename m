From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 16:12:24 +0000
Message-ID: <41915.c396996443@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396996443
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that a standardized flag is a good idea. But I don't see a significant added cost in this case. It's a library, and all this does is put the already compiled `.o`'s into an additional `.a` archive.

Building entire applications statically is a different story... Maybe we should distinguish between building libraries (always with static output if supported) and applications (controlled by a global flag)
