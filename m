From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebook2cw: init at 0.8.2
Date: Thu, 09 Nov 2017 16:06:03 +0000
Message-ID: <31416.c343202546@nixpkgs.nixlore.dev>
In-Reply-To: <31416@nixpkgs.nixlore.dev>
References: <31416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31416#issuecomment-343202546
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, macOS build fails due to missing `gcc`: https://travis-ci.org/NixOS/nixpkgs/jobs/299664746

I'm pretty sure this can be resolved by adding this to the derivation:

```
  postPatch = ''
    substituteInPlace Makefile --replace gcc cc
  '';
```

At least it builds with `clangStdenv`.
