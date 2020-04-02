From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Thu, 02 Apr 2020 09:31:46 +0000
Message-ID: <67032.c607732200@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-607732200
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout I was just asking in case you would immediately know from your experience with this.

I figured it out myself so just for the record if some else having this issue will land here looking for help - I needed to link to `gfortran` on my nixos machine to make project work with stack. Essentially just this line in `project.cabal`:

```
    extra-libraries:     gfortran
```

I recommend using cabal flag and putting it to flag directive as just adding this might break compilation on system where gfortran is not available:

```
....
Flag GFortran
  Description: Link GFortran
  Default:     False
...
executable foo
  ...
  if flag(gfortran)
    extra-libraries:     gfortran
...
```
