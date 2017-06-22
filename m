From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The LLVM man pages change is miserable
Date: Thu, 22 Jun 2017 06:13:20 +0000
Message-ID: <26756.c310285728@nixpkgs.nixlore.dev>
In-Reply-To: <26756@nixpkgs.nixlore.dev>
References: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756#issuecomment-310285728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to build an output independent from the rest of the package?

```
llvm = stdenv.mkDerivation {
  man = stdenv.mkDerivation {
  };
}
```

Then a change to python would only rebuild the man pages, but not any other program using llvm.
Otherwise it could be a dedicated package: `llvm-manpages`
