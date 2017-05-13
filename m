From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs hexl-mode
Date: Sat, 13 May 2017 09:59:15 +0000
Message-ID: <25756.c301238178@nixpkgs.nixlore.dev>
In-Reply-To: <25756@nixpkgs.nixlore.dev>
References: <25756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25756#issuecomment-301238178
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried it but perhaps you can use `hexl-program` variable to override the path, and point it at `/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/hexl` (with the downside of needing to be updated if the hash of the package changes for any reason).

```
hexl-program is a variable defined in ‘hexl.el’.
Its value is "hexl"

  This variable may be risky if used as a file-local variable.

Documentation:
The program that will hexlify and dehexlify its stdin.
‘hexl-program’ will always be concatenated with ‘hexl-options’
and "-de" when dehexlifying a buffer.

You can customize this variable.
```
