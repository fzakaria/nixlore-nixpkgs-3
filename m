From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasma-5: 5.16.5 -> 5.17.0
Date: Sun, 20 Oct 2019 17:55:48 +0000
Message-ID: <71232.c544275322@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232#issuecomment-544275322
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently blocked by the plasma startup script which has been completely rewritten in C++ (was previously made in Bash)

Although we "patch" the startup scripts, ours versions are essentially a rewrite. Over the years, almost every line of the original script has been replaced. Many, many things are broken in upstream's scripts in ways that are not obvious at first. If we want to patch the new C++ startup files, we will need to go through line by line in comparison with the shell scripts.

What a completely useless vanity rewrite. :angry: 

Unless you can find some new functionality (I looked at the source and I can't): I strongly recommend that, instead of patching upstream's scripts, we delete `startplasma` and friends in `postInstall` and replace them with our existing scripts.
