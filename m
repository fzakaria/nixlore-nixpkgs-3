From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Mon, 17 Feb 2020 03:36:32 +0000
Message-ID: <79707.c586803731@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-586803731
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why yet, but I have a suspect: `start_kdeinit` has some sanity checks for the environment that it reads (for security) and one of those checks is on the length of each individual environment entry. I suspect that the new `plasma-workspace` dependencies in Plasma 5.17 cause the limit to be exceeded.

I have confirmed that this is, indeed, the case. I believe I can have a patch ready in a day.
