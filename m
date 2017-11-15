From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater: use nix-prefetch-url to get new hash
Date: Wed, 15 Nov 2017 14:30:58 +0000
Message-ID: <31627.c344609453@nixpkgs.nixlore.dev>
In-Reply-To: <31627@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627#issuecomment-344609453
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't mind rewriting that script, as long as the functionality is equivalent or better ;) and that we don't end up in a situation where every single script in nixpkgs is written in a different language. Probably Python is the next most popular one after Bash and Perl.

But, IMHO this 'figure out latest version from GitHub/Apache directory listings/divine knowledge' belongs in another script. In my grand vision (which is not yet written down anywhere unfortunately) there would be a system similar to the phases in stdenv where individual packages could override only some parts of the update process.
