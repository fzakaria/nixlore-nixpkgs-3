From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Wed, 12 Oct 2016 08:45:34 +0000
Message-ID: <19334.c253154764@nixpkgs.nixlore.dev>
In-Reply-To: <19334@nixpkgs.nixlore.dev>
References: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334#issuecomment-253154764
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How interesting. Apparently, `lib` is imported multiple times across NixPkgs (independently in `stdenv`s for different platofrms), so switching off the warning via config would lead to a huge mess.

Hopefully just grepping out the specific warnings will work fine.
