From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding pygame.patch
Date: Thu, 21 Feb 2013 13:54:09 +0000
Message-ID: <134.c13889417@nixpkgs.nixlore.dev>
In-Reply-To: <134@nixpkgs.nixlore.dev>
References: <134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134#issuecomment-13889417
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression doesn't build after this patch has been applied. The problem is that it adds a section

```
patchPhase = ''
  sed -i 's@raw_input(.*@"1"@' config_unix.py
  unset patchPhase
  patchPhase
'';
```

to the `gcovr` expression, but that package doesn't contain a file called `config_unix.py`, so `sed` exits with a non-zero error code. Also, the path to the actual patch file still isn't correct. @MarcWeber, I think it would be best if you'd re-test this patch and submit a new pull request once you're sure that the change works fine.
