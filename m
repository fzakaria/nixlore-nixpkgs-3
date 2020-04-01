From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `location.provider` exist?
Date: Wed, 01 Apr 2020 20:20:22 +0000
Message-ID: <84013.c607469680@nixpkgs.nixlore.dev>
In-Reply-To: <84013@nixpkgs.nixlore.dev>
References: <84013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84013#issuecomment-607469680
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can probably be removed if this is the only place it's used. It looks like it means "is location.latitude and location.longitude set and should it be used to determine location".

I think location.latitude and location.longitude should probably just default to null and we only set those values when it's not null.
