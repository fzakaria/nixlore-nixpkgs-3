From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.magic-wormhole: patch the call to 'locale'
Date: Tue, 27 Feb 2018 09:44:52 +0000
Message-ID: <35388.c368810954@nixpkgs.nixlore.dev>
In-Reply-To: <35388@nixpkgs.nixlore.dev>
References: <35388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35388#issuecomment-368810954
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `propagatedBuildInputs` should typically be avoided
- in python the wrappers currently consider the `propagatedBuildInputs` and add their `/bin` to `PATH`. While this works, and is currently the solution, we should eventually get rid of it.
