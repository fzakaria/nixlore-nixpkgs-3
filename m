From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:14:50 +0000
Message-ID: <67893.c527208332@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527208332
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 I see now that you already patched some packages to find CUDA, what do you think of my suggestion instead?

My argument is that it's less error-prone that way (especially if application links to `libcuda` directly, in which case it's very difficult to notice that it's broken), makes CUDA applications easier to package and that our old policy was to avoid patching all the world, opting for `LD_LIBRARY_PATH` when we cannot fix this by controlling only dispatcher libraries.
