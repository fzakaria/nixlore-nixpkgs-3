From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.1.9 -> 1.1.10
Date: Tue, 21 May 2019 12:39:41 +0000
Message-ID: <61793.c494373795@nixpkgs.nixlore.dev>
In-Reply-To: <61793@nixpkgs.nixlore.dev>
References: <61793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61793#issuecomment-494373795
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the derivation to not pass in any msgpack-python, instead use the one bundled with borgbackup itself, as the former seems to be strongly discouraged:

> optionally, we still support using an external msgpack (see hints in setup.py), but this requires solid requirements management within distributions and is not recommended. borgbackup will break if you upgrade msgpack to an unsupported version.

with that change, borgbackup vm tests still pass, so this seems to work :-)
