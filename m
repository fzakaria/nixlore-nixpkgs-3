From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Fri, 04 Mar 2016 10:58:14 +0000
Message-ID: <12847.c192232477@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-192232477
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I wasn't clear enough. I think evolution only uses the build-time directory to lookup for modules, which would be `/nix/store/kxs9f1gj4ybvcmjjnxy5fswvk8dbchkg-evolution-3.18.4/lib/evolution/modules` .
You should check the sources to understand whether this is the case, or do some strace.

If that's the case, I think evolution should be patched to use a list of directories being provided at runtime (like `EVOLUTION_MODULES_PATH`), instead of just relying on a build-time single directory.
