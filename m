From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 14:19:17 +0000
Message-ID: <19895.c256361717@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256361717
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to side with @copumpkin here, I don't want to resurrect `libiconvOrNull`.

An alternative to @copumpkin's suggestion (I'm not sure how difficult that would be) would be to include `libiconv` in the Darwin stdenv as it (implicitly) is on Linux. I think I suggested this a while ago and there were objections, but it really does seem to be the simplest solution to me. More generally, I think we should specify a common set of libraries that stdenvs must supply. This might in practice be "anything glibc provides" but at least then we'd have feature parity across stdenvs.
