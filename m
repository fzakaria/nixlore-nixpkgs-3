From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Sun, 12 Aug 2018 11:47:18 +0000
Message-ID: <24386.c412337334@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-412337334
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #29441 we have the password reuse feature. I think this should be enough to solve this issue. Using an extra keyfile, depending on its location, doesn't really change any security properties because both the passphrase and key eventually unlock a master key that's stored encrypted in the LUKS header.

Feel free to reopen if you disagree though.
