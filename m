From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Thu, 23 Feb 2023 15:38:08 +0000
Message-ID: <79303.c1441994765@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1441994765
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the distinction in the above 2 posts matters for what I'm proposing:

That if there's a cleaner way to pass something to the build system, use that instead of the `NIX_CFLAGS_COMPILE` hack.

In cases where there is no other way, using the `NIX_CFLAGS_COMPILE` hack is fine, but it should be commented in packages why the hack is needed (e.g. `# Upstream build system does not have a configure flag for library X`).

So there should be no difference in buildability.

The point of my issue description is that there are many cases in nixpkgs where the hack is used unnecessarily, and that that leads to the hack being copy-pasted around too much.
