From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Thu, 24 Jan 2019 08:34:14 +0000
Message-ID: <53436.c457110975@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-457110975
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen re: TLS: all (if I remember correctly; in any case, most) of the Nixpkgs fetchers intended for direct use in packages do not verify certificates; the assumption is that if hash is given, why bother how the content was obtained — and size leaks do indeed kill all or almost all privacy when downloading tarballs (size leaks can even damage privacy of encrypted VoIP, and popular tarballs on a single server are known to attackers in advance).

With TOFU that means zero MITM protection.

The main benefit is probably that an old Nixpkgs checkout without fresh certificates can still build something.

I think, given the popularity of manual TOFU which is not going to disappear overnight, we should convert all the fetchers to opt-out certificate checking: the default is to check, but there are both a fetcher parameter and a global option to skip verification (the first is useful for packages with known-non-trivial setups, like special-purposes CA certificates; the second is useful in case Nixpkgs checkout is too old)
