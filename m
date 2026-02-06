From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 12:52:16 +0000
Message-ID: <487497.c3860284380@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3860284380
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206125216.3bA0pELgQsToguTUnUHOouUkfflKCs-lXWJZLlnYOk4@z>

Idk if I like adding `/run/current-system` to rpath. We have in general avoided this At All Cost in NixOS. (E.g. why we have nscd for nss modules).

I got enormous pushback in the past when I tried doing something similar for NSS. I need to find the original discussions.

If the libraries in `/run/current-system` are ABI incompatible with the cryptsetup binary people are running you'll run into undefined behaviour.  Not something that sounds pleasant for cryptsetup.

For this reason idk if this is a good idea. I feel like this needs more discussion?
