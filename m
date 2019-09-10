From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Tue, 10 Sep 2019 09:41:01 +0000
Message-ID: <68384.c529857843@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-529857843
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It's strange because `cl-sqlite` is part of the systems:
>```
>curl -s http://beta.quicklisp.org/dist/quicklisp/2019-07-11/systems.txt | grep cl-sqlite
>cl-sqlite sqlite sqlite cffi iterate
>```

Project `cl-sqlite` has system file `sqlite.asd` with system `sqlite` and dependencies `cffi` and `iterate`.

As the conversion script works system-by-system, I would try adding `sqlite` instead of `cl-sqlite`.
