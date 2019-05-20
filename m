From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No -lgfortran when gcc and gfortran are installed
Date: Mon, 20 May 2019 07:57:53 +0000
Message-ID: <61736.c493878658@nixpkgs.nixlore.dev>
In-Reply-To: <61736@nixpkgs.nixlore.dev>
References: <61736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61736#issuecomment-493878658
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will probably want
```
  nativeBuildInputs = [
    buildPackages.gfortran
    buildPackages.stdenv.cc
  ];
```
