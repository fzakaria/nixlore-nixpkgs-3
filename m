From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell breaks if bash is in scope
Date: Mon, 02 Oct 2017 14:17:18 +0000
Message-ID: <29960.c333547892@nixpkgs.nixlore.dev>
In-Reply-To: <29960@nixpkgs.nixlore.dev>
References: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960#issuecomment-333547892
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observe same "picture" when run `nix-shell` inside `nix-shell`, btw

```
[danbst@LX:~]$ nix-shell -p stdenv

[nix-shell:~]$ nix-shell -p stdenv

\[\][nix-shell:~]$\[\] 
```

EDIT: oh nice, the trick from @cleverca22 fixes my issue too!
