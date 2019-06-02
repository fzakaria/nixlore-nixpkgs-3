From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 21:39:36 +0000
Message-ID: <62314.c498067684@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498067684
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just noticed the old gnat was broken in a sense: It sets the gnat cflags (for which the world rebuilding add flags patch is needed) to `-aI$basePath/adainclude -aO$basePath/adalib`, but `$basePath` was empty, so it turned into `-aI/adainclude -aO/adalib`, which are paths outside the nix store, so they got removed. Apparently they weren't necessary? I apparently fixed those paths and now it complains about `gcc` receiving `-aI` and `-aO` flags which it doesn't know what to do with. I'm going to try and see what happens if I drop all the gnat cflags stuff.
