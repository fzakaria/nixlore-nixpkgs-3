From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: sed from gnused, not coreutils! fix bad path
Date: Sat, 04 May 2019 02:00:39 +0000
Message-ID: <60903.c489284881@nixpkgs.nixlore.dev>
In-Reply-To: <60903@nixpkgs.nixlore.dev>
References: <60903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60903#issuecomment-489284881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we check udev rules for valid paths?
> Maybe we can add a check for this sort of thing,

This is particularly difficult one since the invalid path is inside a string.

I actually prefer passing the full path to `substituteAll`, that could be more conducive to linters.
