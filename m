From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.8.1 build failure on stdenv-updates.
Date: Sat, 27 Jul 2013 08:47:07 +0000
Message-ID: <778.c21661975@nixpkgs.nixlore.dev>
In-Reply-To: <778@nixpkgs.nixlore.dev>
References: <778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/778#issuecomment-21661975
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... I'm getting `configure: error: -with-host-libstdcxx needs an argument` with gcj48. It should probably look more like what we already have there

```
${stdenv.lib.optionalString (ppl != null && ppl ? dontDisableStatic && ppl.dontDisableStatic)
    "'--with-host-libstdcxx=-lstdc++ -lgcc_s'"}
```

only it is no longer activated, as the current ppl don't have the dontDisableStatic argument at all.
