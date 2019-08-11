From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Sun, 11 Aug 2019 11:29:19 +0000
Message-ID: <66391.c520220653@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-520220653
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused over the necessity of `rm`ing the files from `coreschema` - it seems to remove functionality.

The tests for `coreschema` can be enabled in a similar way as above:

```
  src = fetchFromGitHub {
    repo = "python-coreschema";
    owner = "core-api";
    rev = version;
    sha256 = "027pc753mkgbb3r1v1x7dsdaarq93drx0f79ppvw9pfkcjcq6wb1";
  };
```

and

```
  checkInputs = [ pytest ];
  checkPhase = ''
    mv coreschema coreschema.hidden
    pytest tests
  '';
```

However these naturally include tests for the modules you've `rm`ed, which of course fail because they can't find the files. But if you leave those files _in_, the tests pass 100% for me, and what's more the tests for `coreapi`, depending on _it_, pass 100%. So this would seem to indicate that it's functioning properly (this is python 3.7). What exactly is the problem you're having with these files present?
