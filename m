From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Tue, 04 Oct 2016 19:08:24 +0000
Message-ID: <19195.c251483102@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-251483102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect the reason is our building of llvm as many separate shared libs, which is said to be a deprecated combination. We fixed that since 3.8 by building as a single shared lib; IIRC this won't be easy to backport to older versions.
