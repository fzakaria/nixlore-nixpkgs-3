From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.runCommand: passAsFile (buildCommand can be very long)
Date: Thu, 09 Jun 2016 09:13:01 +0000
Message-ID: <15803.c224841225@nixpkgs.nixlore.dev>
In-Reply-To: <15803@nixpkgs.nixlore.dev>
References: <15803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15803#issuecomment-224841225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
eval "$(cat $buildCommandPath)"
```

@domenkozar: this seems a strange way to do it. Why not use the following instead?

``` bash
. "$buildCommandPath"
```

To me it seems cleaner and likely more efficient, but perhaps I'm missing something?
