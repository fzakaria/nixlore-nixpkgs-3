From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Mon, 01 Oct 2018 20:07:43 +0000
Message-ID: <47537.c426044931@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-426044931
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can confirm it is. our sed script just inserts a new line in the beginning without deleting the byte order mark first, so the 3 bytes end up unchanged after new inserted line. So let's get back to your fix...
