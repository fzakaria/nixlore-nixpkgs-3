From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 15:20:12 +0000
Message-ID: <18803.c248645373@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248645373
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea: What if we add a value like

```
enableOptArgs = {
  default = false;
  example = true;
  type = types.bool;
};
```

Then you can write

```
enable = mkOption (enableOptArgs // { description = "Whether to enable to xyz service."; });
```

That way you get both:
- All options in the repo will be defined using `mkOption` directly
- Most cases will still be one line
