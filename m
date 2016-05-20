From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Fri, 20 May 2016 09:21:58 +0000
Message-ID: <15339.c220557679@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-220557679
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that adding "set -x" to the preFixup hook of the derivation is very useful, but I guess you already know that.

But the ultimate trick is 

``` nix
{
   # ...
   preFixup = ''
      set -x
      export PS4='+(''${BASH_SOURCE}:''${LINENO}): ''${FUNCNAME[0]:+''${FUNCNAME[0]}(): }'
   '';
}
```

(source : http://stackoverflow.com/questions/17804007/how-to-show-line-number-when-executing-bash-script)
