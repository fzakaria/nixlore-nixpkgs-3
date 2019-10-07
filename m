From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect packages names or versions according to repology
Date: Mon, 07 Oct 2019 20:55:59 +0000
Message-ID: <68531.c539200513@nixpkgs.nixlore.dev>
In-Reply-To: <68531@nixpkgs.nixlore.dev>
References: <68531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68531#issuecomment-539200513
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you also advocate for
```
name = attrs.name or "${attrs.pname}${lib.optionalString unofficialRelease "-unofficial"}-${attrs.version}";
```
as well? seems like it would be more aligned, even though a larger break from the pre-existing `unstable` paradigm
