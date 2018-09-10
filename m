From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why testing kernel always get compiled??? I don't need it.
Date: Mon, 10 Sep 2018 08:12:31 +0000
Message-ID: <46466.c419825946@nixpkgs.nixlore.dev>
In-Reply-To: <46466@nixpkgs.nixlore.dev>
References: <46466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46466#issuecomment-419825946
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this might shed some light on why the testing kernel is pulled in:
```
nix why-depends /run/current-system nixpkgs.linux_testing
```
