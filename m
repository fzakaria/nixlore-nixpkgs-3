From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libselinux Python bindings cannot be imported
Date: Thu, 18 Aug 2016 10:08:40 +0000
Message-ID: <17808.c240681125@nixpkgs.nixlore.dev>
In-Reply-To: <17808@nixpkgs.nixlore.dev>
References: <17808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17808#issuecomment-240681125
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't help either, but I came up with a patch to the libselinux Makefile that does work.

It puts `_selinux.so` in `site-packages/_selinux.so` instead of in `site-packages/selinux/_selinux.so`.
