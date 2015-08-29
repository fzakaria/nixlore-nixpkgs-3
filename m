From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 16:35:48 +0000
Message-ID: <9526.c136007788@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136007788
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `librt` not required for Linux? Normally, packages link that library so that they have an rpath that allows them to load it dynamically at run-time (or rather, `libpthread` does that, I believe). So, when the library is removed, the package will still compile fine, but it will fail at runtime when calling functions like `pthread_cancel` or something like that.
