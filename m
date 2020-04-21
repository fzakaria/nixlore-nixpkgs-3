From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waybar not showing bar
Date: Tue, 21 Apr 2020 13:24:23 +0000
Message-ID: <85668.c617177447@nixpkgs.nixlore.dev>
In-Reply-To: <85668@nixpkgs.nixlore.dev>
References: <85668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85668#issuecomment-617177447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else wants to fix this issue in their config temporarily until staging gets merged, you can use the following overlay:

```
  nixpkgs.overlays = [
    (self: super: {
      # fix waybar not showing
      inherit (import "${pkgs.fetchFromGitHub {
        owner = "petabyteboy";
        repo = "nixpkgs";
        rev = "bcc7b9adb0378712e4bd7c0e6f51c095814bc5a6";
        sha256 = "168i9brs4fabah0c6cgylflvjsjsfmhj3bamzvxpqxiw6fvpb4zh";
      }}" {}) waybar;
    })
  ];
```

You will not get around compiling gtk3, but everything else is in the binary cache, since this is cherry-picked on top of nixos-unstable.
