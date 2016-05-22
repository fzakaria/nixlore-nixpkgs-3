From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bluetooth` command in tlp package fails due to wrapper?
Date: Sun, 22 May 2016 21:39:54 +0000
Message-ID: <15631.c220858131@nixpkgs.nixlore.dev>
In-Reply-To: <15631@nixpkgs.nixlore.dev>
References: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631#issuecomment-220858131
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, wouldn't something like this work?

<storepath>/bin/bluetooth :
```
# snip
exec <store-path>/real-bin/bluetooth
```
Ie. name the wrapped script/binary the same as the wrapper script, but in a different folder? This would get rid of the ugly `.prog-wrapped` in tools like top, etc. too? I guess there's some drawbacks I don't see though?
