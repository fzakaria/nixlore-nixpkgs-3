From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Tue, 21 Apr 2015 18:06:25 +0000
Message-ID: <7446.c94891515@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94891515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats sounds good to me, but I would add that we could define config in a seperate file along with documentation strings, something like

``` nix
{
  pulseaudioSupport =
    { value = true;
      description = "Pulseaudio support.";
    };

  aesniSupport =
    { value = false;
      description = "Use AES-NI instructions.";
    };
}
```

The benefit being the docstrings could be regexed by helpers inside nix-repl or dumped to json for external tools.
