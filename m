From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Independent applications actually conflict
Date: Sat, 11 Apr 2015 21:46:53 +0000
Message-ID: <7325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7325
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should be independent applications actually conflict:

```
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/7vkigwpw7qkvwpki8yqd4p7sf1ak0gxw-virt-manager-1.0.1/share/glib-2.0/schemas/gschemas.compiled’ and ‘/nix/store/1l57xj9mi30a5dd9zbzdqsrqr3l7ckar-meld-3.12.3/share/glib-2.0/schemas/gschemas.compiled’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```

Then doing something which appears to be conforming to the grammar of PKGNAME, does not work:

```
nix-env --set-flag priority 1 meld-3.12.3                         
error: selector ‘meld-3.12.3’ matches no derivations
```

`nix-env --upgrade` should simply outputs the two pieces of valid code to resolve this situation. 
So, it should not refer to a rather badly defined non-terminal of some badly specified grammar, in this case the symbol PKGNAME, but it should just have done the substitution already in the error message. If _then_ it doesn't work, there is less discussion about who is wrong.

I also think it's rather bad to refer to the symbol PKGNAME in the output, but then when you input that, that the program returns that the thing one has input is suddenly a "selector". While I understand that from an implementation point of view it is indeed a selector, it's rather silly to let the user know about that. It's just leaking implementation details. Similarly, for referring to the word "derivation". A derivation is a concept which only exists _within_ the implementation of the tool. 

In any case, the program could also output something like. "The package FOO does not exist. If you want to list all the packages which do exist according to this particular tool, run command BAR". The tool now behaves as some autistic child; not the way to go.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7325
