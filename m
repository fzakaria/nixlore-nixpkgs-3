From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have official policy for deprecating packages
Date: Tue, 10 May 2016 13:50:13 +0000
Message-ID: <15357.c218162983@nixpkgs.nixlore.dev>
In-Reply-To: <15357@nixpkgs.nixlore.dev>
References: <15357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15357#issuecomment-218162983
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while ago, we were talking about cordoning off a separate section that lets us see all deprecated packages in one place.

```
{
  pkgs = import ./all-packages.nix // ./deprecated-packages.nix;
}
```

Or something like that. The message would be standardized across all deprecated packages, and probably just mapped over the attrset, with each value possibly providing more detail as needed.
