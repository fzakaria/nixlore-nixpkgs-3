From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make numpy and scipy depend on openblas
Date: Tue, 26 May 2015 18:22:47 +0000
Message-ID: <7996.c105624436@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996#issuecomment-105624436
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, OK well I'm getting a segfault in the numpy tests when building with openblas. Yikes. Googling around I don't see anyone else getting this issue but I might investigate further... I guess for now sticking with atlas is the best.

I suppose one thing that I could do is attempt to write a custom test function so that we can confirm that it works, as currently numpy has `doCheck = false`.
