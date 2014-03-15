From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 09:04:26 +0000
Message-ID: <1957.c37721096@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37721096
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @MarcWeber 

Thanks for opening this issue, I totally agree it should be discussed.

`overrideDerivation` makes it east to append one buildinput (untested code):

```
lib.overrideDerivation pygtk (attrs: {
      buildInputs = attrs.buildInputs ++ [ foo ];
    });
  };
```

About the speed of `overrideDerivation`: I wouldn't bother too much. Once Nix gets big enough, we can focus on optimizations.

Note that you can always add additional parameters to the function of the file that will customize the derivation.

I'm thinking such discussions lead to a call to write design patterns about Nix and nixpkgs. But before people go crazy and contribute docs, I think we need to make documentation contributions (at least for nixpkgs) a bit more friendly. I did a quick experiment to convert current docbook to restructuredtext (with pandoc), see results here http://static.domenkozar.com/nixpkgs-manual-sphinx-exp/
