From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram & friends depend on linux kernel shebang feature
Date: Sat, 21 Nov 2015 21:47:39 +0000
Message-ID: <11133.c158684450@nixpkgs.nixlore.dev>
In-Reply-To: <11133@nixpkgs.nixlore.dev>
References: <11133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11133#issuecomment-158684450
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking out loud:

`makeWrapper` could generate and build a simple C program, injecting the the flags as an array of strings. To recover the flags, we'd have another really small program that `dlopen`s the binary, calls `dlsym(handle, "<name-of-magic-symbol>")`, and then prints the array of strings (could be formatted with a delimiter - null perhaps - or maybe as bash array syntax).

Now, we could just use `getopt(3)` on the array and handle the flag processing in the program, or we could instead generate code that does just the right thing. I don't have any strong feelings here.

How does that sound?
