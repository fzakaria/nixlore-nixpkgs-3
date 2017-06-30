From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Fri, 30 Jun 2017 13:00:46 +0000
Message-ID: <26951.c312260947@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-312260947
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And when not only considering shell scripts (where it's "merely" a bit of extra effort) there are tools where it's totally impossible to have funky characters in filenames (just a few examples):
- Makefile functions (like `sort`, `filter-out`, etc...) deal with string elements separated with space (since there is no real list datatype in make) and make doesn't do any sort of string quoting.
- You can't escape a `:` in the `PATH` environment variable,  so colons are out.
- You often can't escape things in config files where you need to write out paths, like `/etc/passwd` or `ssh_config`. So a newline in a such path means you are hosed.
