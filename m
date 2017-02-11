From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 17:55:42 +0000
Message-ID: <22668.c279163530@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279163530
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe use
```
makeFlags = [] ++ optionals (builtins.hasAttr 'makeFlags' old) [ "flag1" "flag2" ];
```
