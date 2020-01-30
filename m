From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Thu, 30 Jan 2020 17:29:59 +0000
Message-ID: <78792.c580365677@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-580365677
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardest part here is that we want to set values per target. Using shell arrays means nested arrays. That does not seem like a very good idea to me. Therefore, I suggest using JSON directly. It's a pain for hooks written in bash, but long-term I think that's the best way forward. Together with structured attributes this seems like a good goal for 20.09.
