From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Fri, 05 May 2017 07:44:52 +0000
Message-ID: <25526.c299402708@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-299402708
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, didn't know that would work… I thought that `dvorak` has to be specified as 
```
  services.xserver = {
    layout = "us";
    xkbVariant = "dvorak";
  };
```
when I was merging #23709 … Should it be reverted then?

The layout didn't really go away, but the check added assumes one specific way of choosing the layout (the one that is usually documented in relation to X).

@lheckemann
