From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sun, 06 Jan 2019 14:58:41 +0000
Message-ID: <53261.c451747952@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#issuecomment-451747952
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

> I looked at the source code and they want either the `ledger` or `hledger` executables in PATH.
> So i think adding either of those to `propagatedBuildInputs` should suffice.
> 
> Though I'm not sure if users would want both of them? I did notice that there's both `ledger-autosync` and `hledger-autosync` executables.
> 
> Also I figured a way to get tests "working" after reading https://github.com/egh/ledger-autosync/tree/ddb24c11c26ee36b4b96eac31665eda0d34621e6#testing
> 
> Adding
> 
> ```
> checkInputs = with python3Packages; [ ledger hledger nose mock ];
> 
> checkPhase = ''
>   nosetests -a generic -a hledger
> '';
> ```
> should work.

I did this but also ran it against ledger. The two programs differ in output, but ledger-autosync can talk to them both. I think its best to test against both as the default test suite does.
