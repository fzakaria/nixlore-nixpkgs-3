From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: wrap manually
Date: Mon, 12 Aug 2019 04:15:46 +0000
Message-ID: <66483.c520294582@nixpkgs.nixlore.dev>
In-Reply-To: <66483@nixpkgs.nixlore.dev>
References: <66483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66483#issuecomment-520294582
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapProgram` will pass the original name as argv 0 to the program, but programs that use the platform-specific mechanism of reading the running executable name end up displaying the wrong name.
