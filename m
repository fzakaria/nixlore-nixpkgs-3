From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Fri, 13 May 2016 10:14:19 +0000
Message-ID: <14907.c219005084@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-219005084
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH... what about replacing the whole set of substitute\* functions by a single small C program (`substitute` with the same functionality as before and `substitute -i` as an alias for `substituteInPlace` and `substitute -a` as an alias for `substituteAll`)? I mean the functionality is very simple and we don't need to make it ugly to read by even uglier shell workarounds.
