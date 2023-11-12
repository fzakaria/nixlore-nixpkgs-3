From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang link time optimization not working on OSX
Date: Sun, 12 Nov 2023 23:32:51 +0000
Message-ID: <19098.c1807281048@nixpkgs.nixlore.dev>
In-Reply-To: <19098@nixpkgs.nixlore.dev>
References: <19098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19098#issuecomment-1807281048
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding lld, I'm not sure why it is not default anyways, maybe someone here know more?

lld isn’t a drop-in replacement for ld64. It doesn’t work with xcbuild or Qt’s build system (and probably others). I tried linking the Darwin stdenv with it, but it wasn’t even able to do that. I plan to try again with the clang 18 update next year, but it doesn’t look like much has changed so far upstream.
