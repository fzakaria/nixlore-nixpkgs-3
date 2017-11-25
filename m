From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] newsboat: init at 2.10.1
Date: Sat, 25 Nov 2017 00:47:13 +0000
Message-ID: <31719.c346909824@nixpkgs.nixlore.dev>
In-Reply-To: <31719@nixpkgs.nixlore.dev>
References: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719#issuecomment-346909824
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tasmo If you look at [newsboat's Makefile](https://github.com/newsboat/newsboat/blob/master/Makefile#L221-L239), you can see a bunch of lines ending in `|| true`, mostly to do with building and installing docs.  That swallows any errors on the line.  I'd suggest adding another substitution to replace them with an empty string.  That way the errors will become visible and give you more information.

Also you seem to have accidentally pulled in a bunch of other people's commits; be sure to rebase and get rid of those.
