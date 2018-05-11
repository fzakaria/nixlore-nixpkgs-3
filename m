From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode cpptools extensions not working
Date: Fri, 11 May 2018 18:31:38 +0000
Message-ID: <35088.c388448573@nixpkgs.nixlore.dev>
In-Reply-To: <35088@nixpkgs.nixlore.dev>
References: <35088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35088#issuecomment-388448573
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `vscode-with-extensions` and https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vscode-extensions/cpptools/default.nix then you can get it to work. Still haven't figured out if this means that I need to manage all my vscode extensions in nix tho.

I have this in my packageOverrides (pinnedPkgs is my thing):

```
      vscodeCpp = pinnedPkgs.vscode-with-extensions.override {
        vscodeExtensions = with vscode-extensions; [ ms-vscode.cpptools ];
      };
```
