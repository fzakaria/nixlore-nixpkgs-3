From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustc: 1.0.0 -> 1.1.0
Date: Thu, 09 Jul 2015 18:06:58 +0000
Message-ID: <8668.c120089370@nixpkgs.nixlore.dev>
In-Reply-To: <8668@nixpkgs.nixlore.dev>
References: <8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8668#issuecomment-120089370
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you're referring to #8567.

It could be because of that, but this type of problem is more likely to be because you didn't update the hash when you switched to using `refs/tags/0.3.0` instead of the commit hash. Did you forget to do this, by any chance?

Note that you won't necessarily experience this error even if you forgot to update the hash, because Nix will reuse the output of the previous hash if you had already downloaded it. This means it would work on your machine (because Nix had already fetched the contents that had the previous hash), but it wouldn't work on others...
