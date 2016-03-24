From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deco: init at 0.0.1
Date: Thu, 24 Mar 2016 20:16:55 +0000
Message-ID: <14180.c201002484@nixpkgs.nixlore.dev>
In-Reply-To: <14180@nixpkgs.nixlore.dev>
References: <14180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14180#issuecomment-201002484
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I would suggest making `hsetroot` and `fluxbox` optional, though, as it will increase the closure size for no benefit for people who do not make use of those features. What you can do is something like

```
{ stdenv, ..., fluxbox ? null }:
{
  # ...
  postFixup = ''
    # ...  
  '' + stdenv.lib.optionalString (fluxbox != null) ''
      substituteInplace $out/bin/deco --replace "fluxbox" "${fluxbox}/bin/fluxbox"
  '';
}
```

etc.
