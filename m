From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Thu, 22 Jan 2015 07:27:53 +0000
Message-ID: <5895.c70981382@nixpkgs.nixlore.dev>
In-Reply-To: <5895@nixpkgs.nixlore.dev>
References: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895#issuecomment-70981382
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking that perhaps we could have a `nukeReferences` attribute that gets applied in `fixupPhase`, allowing me to instruct the script that the listed attributes should definitely _not_ be in the references after building. It would then behave like the regular `nuke-refs` script, except only on the store paths you specify. It wouldn't be fully automatic, but would save us from having to track down specific paths, and would allow us to make a clear assertion that some things should not be needed at runtime.
