From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.5 darwin
Date: Sat, 12 Sep 2015 11:00:31 +0000
Message-ID: <9558.c139749172@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558#issuecomment-139749172
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, that definitely helps. `go15packages.crypto` now builds. However, `go15packages15.text` (and `go15packages.net`) now barf:

```
# golang.org/x/text/collate/tools/colcmp
/nix/store/59cqpi77rvqsr4zc4jqviz1cw7043wpv-go-1.5.1/share/go/pkg/tool/darwin_amd64/link: /nix/store/59cqpi77rvqsr4zc4jqviz1cw7043wpv-go-1.5.1/share/go/pkg/tool/darwin_amd64/link: combining dwarf failed: open /private/var/folders/rj/8lnf662s3mlgzv5mcq2r2fnc0000gn/T/nix-build-go1.5-text-2015-08-27.drv-2/go-link-257204833/go.dwarf: no such file or directory
builder for ‘/nix/store/lmgwldkrwmbrcmwg3a4fbxwi86namwd7-go1.5-text-2015-08-27.drv’ failed with exit code 1
error: build of ‘/nix/store/lmgwldkrwmbrcmwg3a4fbxwi86namwd7-go1.5-text-2015-08-27.drv’ failed
```

Might be an unrelated problem though.
