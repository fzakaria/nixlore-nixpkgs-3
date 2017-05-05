From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 22:13:10 +0000
Message-ID: <24314.c299587835@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299587835
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original behavior was just to redirect stderr to /dev/null in that particular fenv call, the one which sources the NixOS environment.

Modifying the received path in the current situation now means that we're not only using a fish script to run the environment modifications in some existing bash script, we're rewriting the damn bash script, too. If we're doing that, why not write a fish script? Another equally uncomfortable solution would be modifying fish-foreign-env so that it handles setting the PATH differently, and suppresses output there. It seems to me like if we want to get this right, we should create something like whatever emits the set-environment file to emit a fish script, and within that script have it suppress stderr only for `set` when we're manipulating the PATH. If we did that, we could also eliminate our dependency on the foreign-env for initializing fish on NixOS. 

To get this moving, why don't we just revert to the old behavior (which will not suppress stderr for anything but sourcing that one environment file) and open a new issue for generating a set-environment.fish file on NixOS along with the set-environment file?
