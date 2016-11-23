From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 12:19:57 +0000
Message-ID: <20639.c262499090@nixpkgs.nixlore.dev>
In-Reply-To: <20639@nixpkgs.nixlore.dev>
References: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639#issuecomment-262499090
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix 1.11 `download-from-binary-cache.pl` script just calls curl and this is the tool that is broken. So it's IMHO independant of Nix yet Nix suffers from it.

I believe the commit you mentioned is for the 1.12 branch where this script has been rewritten in C++. The commit message just indicates that narinfos are downloaded faster, probably due to request multiplexing, but doesn't say anything about bigger NARs.
