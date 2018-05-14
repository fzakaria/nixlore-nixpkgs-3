From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: znapzend broken
Date: Mon, 14 May 2018 23:23:28 +0000
Message-ID: <40516.c388993632@nixpkgs.nixlore.dev>
In-Reply-To: <40516@nixpkgs.nixlore.dev>
References: <40516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40516#issuecomment-388993632
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It almost certainly tried to run it and since it didn't get a non-zero exit code, or a help message, it didn't comment on it. I'll add an issue to warn about binaries that return non-zero exit codes; we will see if that gets annoying, since nixpkgs-update doesn't really know how to run specific binaries.
