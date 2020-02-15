From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass Extensions not working(pass-import, pass-update, pass-tomb ...)
Date: Sat, 15 Feb 2020 04:59:32 +0000
Message-ID: <78353.c586554276@nixpkgs.nixlore.dev>
In-Reply-To: <78353@nixpkgs.nixlore.dev>
References: <78353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78353#issuecomment-586554276
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of your packages matters. You have both `pass` and `pass.withExtensions` in your global packages defined. The order of packages is important, because who comes first - wins. See an example:
```
$ nix-shell -E 'with import ./.{}; mkShell { buildInputs = [ 
    pass 
    (pass.withExtensions (ext: with ext; [pass-import])) 
]; }'

[nix-shell]$ pass import
Error: import is not in the password store.

$ nix-shell -E 'with import ./.{}; mkShell { buildInputs = [ 
      (pass.withExtensions (ext: with ext; [pass-import])) 
      pass 
]; }'

[nix-shell]$ pass import
 [x] Error: password manager not present. See 'pass import -h'
```
(but there are also `hiPrio` and `lowPrio` modifiers, which can change priority of a package)
