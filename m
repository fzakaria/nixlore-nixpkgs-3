From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Sat, 17 Mar 2018 11:30:48 +0000
Message-ID: <37118.c373913216@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-373913216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to use
```
paraview.override {
  python = python.withPackages (ps: with ps; [ numpy ]);
}
```
