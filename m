From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Mon, 23 Nov 2015 09:16:24 +0000
Message-ID: <11219.c158883079@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-158883079
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. What about `nix-store -qR /nix/store/75b1vkjfia3x6qwn7j592ypg33xj1vjh-zathura-core-0.3.3 | grep gtk` ? Either you have an `LD_LIBRARY_PATH` somewhere, or zathura uses dynamic loading and the gtk version used for it is wrong.
