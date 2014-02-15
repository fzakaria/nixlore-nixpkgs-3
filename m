From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Sat, 15 Feb 2014 17:04:15 +0000
Message-ID: <1751.c35161189@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-35161189
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that "GitHub search" is actually a lot more useless than I thought it was; it doesn't seem to do full-text search. `git grep` does the job and the git package is here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/git/default.nix

Second issue; when I said "fine, no problem", I was wrong. I don't know what that error message is asking me to do. I can see that the git package is a function that accepts an argument `guiSupport`. But I don't call that function; something in Nix does. I suppose I could wrap the function, like

```
systemPackages = [
  ...
  (args: pkgs.git (args { guiSupport = true; }))
  ...
];
```

where `args { guiSupport = true; }` is a functional update like in Haskell. But I don't know how to do functional update in Nix.
