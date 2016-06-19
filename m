From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: include goDeps in nix-shell GOPATH
Date: Sun, 19 Jun 2016 10:38:05 +0000
Message-ID: <16297.c226990335@nixpkgs.nixlore.dev>
In-Reply-To: <16297@nixpkgs.nixlore.dev>
References: <16297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16297#issuecomment-226990335
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been playing with this and for some dependencies it seems to work! if i want to use a lib which is not already listed in `../../libs.json` in `nixpkgs` i don't see how to support that with this patch.

# example1

i noticed this:
- without having `"include": "../../libs.json",` in the `deps.json`, no error will appear, it just won't find any dependencies listed in `deps.json` later on. i would like to see an error here.
- using `"include": "../../libs.json",`, in the `deps.json`, makes it find `golang.org/x/net`
- using `"include": "../../../libs.json",` makes it fail with:
  
  ```
  error: opening file ‘/home/joachim/Desktop/projects/nixos/nixpkgs/pkgs/development/libs.json’: No such file or directory
  ```

# example2

it seems to ignore some dependencies from `deps.json` file, which is located in the project directory.

```
[
  {
    "include": "../../libs.json",
    "packages": [
      "golang.org/x/net",
      "asdofoasidioasdfiogolang.org/x/net/webfoo"
    ]
  }
]
```

beucase there is never a failure for the above dependency `asdofoasidioasdfiogolang.org/x/net/webfoo`.

# request
- please show me how to use my own custom `libs.json` and `deps.json` extensions, which might be in the project directory where i run `nix-shell` from.
- there should be an error message when a dependency listed in `packages` is not in the `nixpkgs`'s global `libs.json`
