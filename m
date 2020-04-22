From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: "Save as Admin" broken
Date: Wed, 22 Apr 2020 17:38:19 +0000
Message-ID: <49643.c617926016@nixpkgs.nixlore.dev>
In-Reply-To: <49643@nixpkgs.nixlore.dev>
References: <49643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-617926016
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, it is a workaround, not a fix. I think it would be a bad Idea to simply add this to the vscode package. As I understand it, Nix' philosophy is to have no global state but `/bin` and `/usr/bin` are global state.

Just imagine, that another electron app also uses the `sudo-prompt` dependency but in an earlier version that depends on an earlier version of `pkexec` (just imagine there were breaking changes in the usage of the parameters or so). Then it is not possible to have both vscode and the other electron app installed (or at least one of them will not work correctly). 

This is exactly what Nix / NixOS tries to avoid. I think it would be better to fix the path before building the vscode package (ie. download the sourcecode of vscode, install npm depenencies, apply a patch to the sudo-prompt file, build vscode).

Even better would be to fix the sudo-prompt npm package in the first place. I'd send them a pull request but I currently have no time for that.

But I'll check if this is a known issue and if not, I will file a new one.
