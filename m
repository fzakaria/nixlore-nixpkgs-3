From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Fri, 02 May 2025 16:43:01 +0000
Message-ID: <32556.c2847660945@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2847660945
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just copied this module from Misterio77's config verbatim (except for the custom plymouth theme): https://github.com/Misterio77/nix-config/blob/a8727347957891bd651aba3bc0e04ca694d6f664/hosts/common/optional/quietboot.nix and it's working flawlessly for me.

I'd encourage anyone who've failed to extract the right incantations from the rune fragments scattered in this thread to try it out.

The only thing that's is a *tiny* bit off to me is the transition to the login screen:
> plymouth -> black screen -> a frame of the previous plymouth screen -> login screen

This is something that always happens even with the default config (without plymouth: replace "plymouth" above with "boot logs"). But I wonder if there's a way to eliminate this black screen gap.
