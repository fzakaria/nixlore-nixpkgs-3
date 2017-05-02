From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.zsh.syntax-highlighting: support custom highlighting patterns
Date: Tue, 02 May 2017 15:53:33 +0000
Message-ID: <25323.c298677369@nixpkgs.nixlore.dev>
In-Reply-To: <25323@nixpkgs.nixlore.dev>
References: <25323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25323#issuecomment-298677369
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great!

Would it, perhaps, make a bit more sense to make the option take an attr-set, though?

```nix
{
  # ...
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = [ "main" "pattern" ];
      patterns = {
        "rm -rf *" = "fg=white,bold,bg=red";
      };
    };
  };

}
```

Presumably, the pattern should be unique anyway.
