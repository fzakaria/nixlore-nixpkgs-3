From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 14:28:12 +0000
Message-ID: <35032.c366249892@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366249892
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bug is probably a bit strong.

I think the question is whenever the caller of the function should be aware of the correlation or if enabling the flag should just add the "data" attribute to the outputs automatically. Depending on where both options are coming from it adds more coupling that necessary. #35040 proposes to add a bit more magic and append the "data" attribute automatically.
