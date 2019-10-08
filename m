From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave: abort when printing figure to pdf
Date: Tue, 08 Oct 2019 13:44:06 +0000
Message-ID: <38459.c539520315@nixpkgs.nixlore.dev>
In-Reply-To: <38459@nixpkgs.nixlore.dev>
References: <38459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38459#issuecomment-539520315
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c this should be reopened, octave lacks `gl2ps` in `buildInputs` so the issue still stands.
```
error: gl2ps_print: support for gl2ps was unavailable or disabled when Octave was built
error: called from
    __opengl_print__ at line 193 column 7
```
I think `gl2ps` should be included in both `octave` and `octaveFull`. Mainly so command line users can still save graphs to a file.

I can make the necessary changes eventually or if someone else wants to that would be nice.
