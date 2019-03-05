From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Tue, 05 Mar 2019 13:54:19 +0000
Message-ID: <24844.c469687614@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-469687614
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminds me of [prelinking](https://linux.die.net/man/8/prelink), but the problem with that is that each library needs to be assigned a fixed address space and the order of inserting packages in the store determines the location, so it's not stateless.

On macOS the linker also prelinks but the link information is stored separately from the binaries and is auto-updated. I wonder if it would be hard to make our own linker that does that.
