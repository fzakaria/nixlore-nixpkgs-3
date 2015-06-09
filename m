From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 09 Jun 2015 19:04:34 +0000
Message-ID: <3594.c110466035@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-110466035
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sure (I did check that KDE packages disappeared from the list). A better test case is:

```
command time nix-instantiate -A kde4.kdelibs
```

... counting second and further runs, as the first one can create derivations. For me it jumps from ~0.26s to ~3.9s!
