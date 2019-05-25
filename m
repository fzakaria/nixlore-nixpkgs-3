From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 09:43:27 +0000
Message-ID: <61760.c495897637@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495897637
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar this issue is specifically about the current implementation in `buildBazelPackage` not interacting well with the sandbox – the since `bazel fetch` goes out into the internet (potentially) and `fetchAttrs` is run as part of regular build, these calls are terminated and build fails.

If we want to keep the current set-up working we need to run the derivation generated from `fetchAttrs` outside of the sandbox.
