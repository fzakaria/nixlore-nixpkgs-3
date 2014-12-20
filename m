From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support building outside of the store
Date: Sat, 20 Dec 2014 21:46:40 +0000
Message-ID: <5379.c67750991@nixpkgs.nixlore.dev>
In-Reply-To: <5379@nixpkgs.nixlore.dev>
References: <5379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5379#issuecomment-67750991
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need this by default? You can always run nix-collect-garbage to clean unusefull things.
Making nix-build storing thing in store (tautology:)) is usefull because it store some precompiled things and that makes it to not rebuild everything for you project, afaik.
And you can also set smth like in our `configuration.nix`

```
  nix = {
    gc = {
      automatic = true;
      dates     = "2 weeks";
    };
  };
```

to keep you machine more clean :)
