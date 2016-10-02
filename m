From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC cannot print its configuration options
Date: Sun, 02 Oct 2016 12:54:42 +0000
Message-ID: <19151.c250969980@nixpkgs.nixlore.dev>
In-Reply-To: <19151@nixpkgs.nixlore.dev>
References: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151#issuecomment-250969980
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason for this is that otherwise gcc would keep a reference to all of its build-time dependencies, since those are hard-coded in the configure string, even if it didn't otherwise need them at runtime.
