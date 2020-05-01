From: "eth-p" <eth-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Fri, 01 May 2020 04:21:25 +0000
Message-ID: <85982.c622240848@nixpkgs.nixlore.dev>
In-Reply-To: <85982@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#issuecomment-622240848
X-GitHub-Login: eth-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before you merge it, would there be an issue if I changed the version format to `YYYY.MM.DD` instead of `YYYYMMDD` as part of the next release (tomorrow)? I had planned on doing it since the last release, but I don't want to cause any issues with package managers.

A couple of other changes to note in that upcoming release:

- The `tput` command is no longer required for anything after building. I replaced it with `stty size`
- I added a `batdiff` script that optionally uses `delta` for printing diffs.
