From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Retain updmap.cfg
Date: Mon, 25 Mar 2019 07:48:47 +0000
Message-ID: <58220.c476088461@nixpkgs.nixlore.dev>
In-Reply-To: <58220@nixpkgs.nixlore.dev>
References: <58220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58220#issuecomment-476088461
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @clefru Did you investigate what this updmap invocation does
> [nixpkgs/pkgs/tools/typesetting/tex/texlive/combine.nix](https://github.com/NixOS/nixpkgs/blob/c3165cba3a995b9c6852082b0cde4445ec91228a/pkgs/tools/typesetting/tex/texlive/combine.nix#L217)
> 
> Line 217 in [c3165cb](/NixOS/nixpkgs/commit/c3165cba3a995b9c6852082b0cde4445ec91228a)
> 
>      perl `type -P updmap.pl` --sys --syncwithtrees --force 
> 
> after you apply this?

Good catch, and interesting case:

With updmap.cfg remove we got this during the build:

```
updmap will read the following updmap.cfg files (in precedence order):
updmap may write changes to the following updmap.cfg file:
  /nix/store/qm36rdipar6synlxhnj6612v0avr5qw1-texlive-combined-2018/share/texmf-config/web2c/updmap.cfg
```

As there are no updmap.cfg files read, this is a no-op, and no changes are written. With updmap NOT removed, so after this commit, we get this:
```
updmap will read the following updmap.cfg files (in precedence order):
  /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg
updmap may write changes to the following updmap.cfg file:
  /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf-config/web2c/updmap.cfg
updmap [WARNING]: generated map uptex-ko-baekmuk.map (from uptex-ko-@koEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map uptex-ipaex.map (from uptex-@jaEmbed@@jaVariant@.map) does not exist, not activating it!
updmap [WARNING]: generated map otf-ko-baekmuk.map (from otf-ko-@koEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map ptex-ipaex.map (from ptex-@jaEmbed@@jaVariant@.map) does not exist, not activating it!
updmap [WARNING]: generated map otf-sc-arphic.map (from otf-sc-@scEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map otf-tc-arphic.map (from otf-tc-@tcEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map otf-ipaex.map (from otf-@jaEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map uptex-sc-arphic.map (from uptex-sc-@scEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map uptex-tc-arphic.map (from uptex-tc-@tcEmbed@.map) does not exist, not activating it!
updmap [WARNING]: generated map otf-up-ipaex.map (from otf-up-@jaEmbed@.map) does not exist, not activating it!
Missing map files found, disabling
        Acorn.map (in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg)
        Alegreya.map (in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg)
        AnnSton.map (in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg)
[...]
        yvt.map (in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg)
        zi4.map (in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf/web2c/updmap.cfg)
in /nix/store/d8izs8l0yrpnmb5vd2pkhsjjhi0n8m2q-texlive-combined-2018/share/texmf-config/web2c/updmap.cfg
Do you really want to continue (y/N)? answer =n=
Please fix manually before running updmap(-sys) again!
```
As you can see the default answer is N, so this does nothing again. In my private postBuild hacks, I do
```
       yes | perl `type -P updmap.pl` --sys --syncwithtrees --force || true
```
to get this to work. However, now we are really starting to affect the texlive derivation output by much more than just a file. We are moving updmap.cfg to a different location, namely texmf-config, and all map files are potentially updated now. I do think that this is good and correct behaviour. However, I am not an expert.
