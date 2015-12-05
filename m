From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: after installation python2 in neovim doesn't function
Date: Sat, 05 Dec 2015 16:59:23 +0000
Message-ID: <11487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11487
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing neovim, executing: ':python print "hello"' in neovim results in

> line   18:  
> Invalid channel "1"                                                                                                                                   

g:python_host_prog in python points to the nvim-python inside the nix store of the neovim-0.1.0 package.  g:loaded_python_provider is "1" though (which is apparently indicative of an error).

If I run nvim-python manually, it works fine, and if I do 'import "neovim"' inside that shell, that also works fine.  Also, running ':python3 print("hello")' works just fine.

By the way, I'm having trouble building the version from nixpkgs master, so this is with the unstable snapshot at 3087ef3.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11487
