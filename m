From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 31 Jul 2015 19:51:55 +0000
Message-ID: <8299.c126796721@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-126796721
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka Sounds very nice indeed!

It would be wonderful to find a way to report all dynamically loaded libraries to stderr (`Loaded /lib64/libasound.so`, `Loaded /lib64/steam-runtime/libasound.so`). That way people who seek to improve our coverage of native libraries can find where Runtime versions are still used and attempt to fix that. Also would help very much in reporting bugs from users, I imagine. Sadly I don't know a way to do this -- if there's no ready debug option for `ld` of any kind this would be hard to implement. I'll look into this later.
