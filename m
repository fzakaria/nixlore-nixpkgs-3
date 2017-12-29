From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 18:56:37 +0000
Message-ID: <33158.c354486211@nixpkgs.nixlore.dev>
In-Reply-To: <33158@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#issuecomment-354486211
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I have to duplicate all of the logic in generic.nix, and keep them up to date. 

Yes, that is true. However, I find that preferable over exposing internals of the generic builder in a public API that other people then want to rely on. Once we do that, we can no longer change internals of our build function without breaking 3rd party code that may not even be a part of Nixpkgs.
