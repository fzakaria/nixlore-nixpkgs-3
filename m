From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Thu, 29 Mar 2018 12:26:24 +0000
Message-ID: <35886.c377219037@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-377219037
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach of iterating over the output of `pkg-config --cflags $foo` for every `foo` in `$dev/lib/pkgconfig/*.pc` and check if there is an `-I/some/absolute/path` where the directory doesn't exist is simple and effective enough.
