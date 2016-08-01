From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: explicitly give runtime dependency because clang isn't coming up as dependency
Date: Mon, 01 Aug 2016 08:13:22 +0000
Message-ID: <13135.c236516478@nixpkgs.nixlore.dev>
In-Reply-To: <13135@nixpkgs.nixlore.dev>
References: <13135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13135#issuecomment-236516478
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fxfactorial,

Is you problem solved ? If not, are you willing to work with me to fix it ?

Nix adds will add a dependency on clang for your package if it _detects_ that your package depends on clang. You cannot force it manually (well, you can... but you should not).

Now there are mostly two ways a package can use another. Either it has an executable linking agains clang libs, then you will get an automatic dependency against these libs and the clang-lib package, or it contains a (bash ?) script that call clang.
In the later case, you need to fixup the script to call `${clang}/bin/clang` instead of plain clang.

It would be damn more easy to help you if we had the code, like avnik said.
This looks like a very easy bug to fix, but we are completely blind here.

Finally, NixOS is a libre project, working thanks to an amazing community of volunteers. I understand that being blocked on packaging something is annoying, but you cannot reasonably expect enterprise-grade support here :-).

I can assure you that you will get answers from me in this thread.

-- Layus.
