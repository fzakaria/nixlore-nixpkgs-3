From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 13:30:33 +0000
Message-ID: <33158.c354446131@nixpkgs.nixlore.dev>
In-Reply-To: <33158@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#issuecomment-354446131
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to add the `getHaskellBuildInputs` function into `lib.nix`. I am not a fan of the notion that the generic builder uses it internally, though. The current code is not particularly beautiful, but it's a linear sequence of simple steps that are all listed in order in one file. I am reluctant to move intelligence out into a separate module unless there's a tangible benefit in terms of code simplification. I don't see that benefit at the moment. Therefore, I'd like to wait a little and see how this new feature develops (i.e. observe whether people actually use it) before committing the generic builder to that structure.
