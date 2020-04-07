From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: add separate `emacs` output
Date: Tue, 07 Apr 2020 21:55:19 +0000
Message-ID: <84663.c610639950@nixpkgs.nixlore.dev>
In-Reply-To: <84663@nixpkgs.nixlore.dev>
References: <84663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84663#issuecomment-610639950
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there's some documentation in `doc/stdenv/multiple-output.xml`, but I have to admin, it's very sparse.

I think in your previous iteration, the code moving manpages etc. was triggering a bug in `multiple-outputs.sh:127`, because there still was something else in `$out/share/…` (`$out/share/emacs`, in our case). Can you push the ref containing the example somewhere? Then we could open an issue to narrow it down and fix it proprly.

By moving things into the `emacs` output before `multiple-outputs.sh`, we might have avoided triggering this edgecase, as $out/share was empty after everything else was moved away by the default handlers.
