From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Remove lib directory if no active libraries
Date: Tue, 25 Oct 2016 18:16:08 +0000
Message-ID: <19848.c256118273@nixpkgs.nixlore.dev>
In-Reply-To: <19848@nixpkgs.nixlore.dev>
References: <19848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19848#issuecomment-256118273
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The isLibrary attribute is something we inherited from earlier versions of Nixpkgs and it should probably be removed. Therefore, I'm reluctant to add logic into the generic builder that depends on it.

I would prefer that "rm" to go into the postInstall attribute by way of override when you need it.
