From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 20:06:49 +0000
Message-ID: <62128.c496296739@nixpkgs.nixlore.dev>
In-Reply-To: <62128@nixpkgs.nixlore.dev>
References: <62128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128#issuecomment-496296739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turning off parallel building might actually defuse the problem. Is it possible to turn off parallel building only for the check phase?

Yeah that would be possible, although a bit hacky. But we don't actually know how many cores it gets built with, and if this is just 1, then this won't necessarily help anything, I think.

So I feel like this PR is a better solution to this problem, especially considering there's other people like in that thread who need to increase this timeout.
