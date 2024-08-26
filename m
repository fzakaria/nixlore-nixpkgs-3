From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically linking readline fails
Date: Mon, 26 Aug 2024 03:30:25 +0000
Message-ID: <25267.c2309234620@nixpkgs.nixlore.dev>
In-Reply-To: <25267@nixpkgs.nixlore.dev>
References: <25267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25267#issuecomment-2309234620
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To compile readline statically nowadays you need to do:

```
$ nix-shell -p pkgsStatic.readline pkgsStatic.musl

$ gcc -static main.c `pkg-config --static --libs readline`
```

Using `glibc.static` fails with `undefined reference` errors but `pkgsStatic.musl` works. Also note the order of the source file (`main.c`), it needs to be first. Putting it at the end of the command will fail with `undefined reference ..` errors  (which is very unintuitive).
