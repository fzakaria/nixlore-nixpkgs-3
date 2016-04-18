From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Mon, 18 Apr 2016 07:25:40 +0000
Message-ID: <14694.c211241887@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-211241887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had an idea right now to instead define out, lib, dev and bin everywhere, aliasing them as needed for packages that are not splitted.

I had thought of that briefly before. It seems the best way I know of to go in long term. To do that properly, these would have to react to vars like `outputDev`, implying that the [process of selecting defaults](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L31) should be done during evaluation and not during build. The complexity of that change is what had dissuaded me from doing it straight away. (The branch was running for years even without adding such changes.)
