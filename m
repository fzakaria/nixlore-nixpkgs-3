From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: use `readlink -e` in builder
Date: Mon, 08 Aug 2016 14:59:23 +0000
Message-ID: <17596.c238264635@nixpkgs.nixlore.dev>
In-Reply-To: <17596@nixpkgs.nixlore.dev>
References: <17596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17596#issuecomment-238264635
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be a fix because of this line I think. We have set -e so when file does actually exist this will fail. It should have been || true or, as you've done, an if.

Oh, I did not realize `set -e` did that. Even after reading `man bash` I still would not have understood that without your explanation. Thanks!
