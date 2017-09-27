From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip fails on darwin with "mv: Argument list too long"
Date: Wed, 27 Sep 2017 02:40:46 +0000
Message-ID: <27448.c332392363@nixpkgs.nixlore.dev>
In-Reply-To: <27448@nixpkgs.nixlore.dev>
References: <27448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27448#issuecomment-332392363
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hamishmack This is likely due to a case-insensitive filesystem, as there are hackage packages (in particular, `comapactable` and `Compactable`) that are indistinguishable on such filesystems and thus cause a hash conflict relative to linux or a case-sensitive darwin fs
