From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Write a guide for debugging (not even WIP)
Date: Sun, 09 Jun 2019 23:52:06 +0000
Message-ID: <62913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62913
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't particularly coherent so far but I figured it's worth starting something.
The goal would be that when something breaks, you know what tool you need to reach for and how to use it to decrease the search space.
Somewhat related might be problem _prevention_.

At least the following should be covered/TODO:

- search the manuals for keywords such as debug
- nix evaluation
  - tracing nix expressions, the various lib tracing functions, etc
- breakpointhook ( + check the manuals)
  - list reference: https://www.youtube.com/watch?v=ULqoCjANK-I
- seq and laziness
- printing some things seems to quit the interpreter, I'm not sure whats going on there?
- NIX_DEBUG
- https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages + check wiki for other materials
- recursive enableDebugging? (on dependents / deps?) (additionally: would be nice to have homogeneous debug enable infrastructure...but thats not a documentation problem.. i.e. a magic enableDebugging that works on everything)
- something to help with noticing failing dlopen calls or somesuch
- testing expressions ( https://github.com/deliciouslytyped/nix-expr-testlib ? )
Edit:
- probably strace , though scope creep to general system debugging? on the other hand nix usage is very broad so...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62913
