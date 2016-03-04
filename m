From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackagesNg: remove old, overlapping emacs package declarations
Date: Fri, 04 Mar 2016 16:14:20 +0000
Message-ID: <13376.c192339693@nixpkgs.nixlore.dev>
In-Reply-To: <13376@nixpkgs.nixlore.dev>
References: <13376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13376#issuecomment-192339693
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Always is a strong word in the face of package authors that never seem to get tired of hacking elisp ;)

Heh, that's quite right. At least, the dependency set will always be consistent. It should be impossible to have two packages try to pull in different versions of a dependency. That's the most we can guarantee from the Nix side.

> So, does removing everything hand-rolled, that's also in elpa or melpa-stable and then only introducing overrides for incompatibility or stuff that we want to pin from melpa, sound like a better plan to you?

Yes, I think that's the way to go.
