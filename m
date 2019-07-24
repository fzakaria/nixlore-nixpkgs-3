From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 06:47:47 +0000
Message-ID: <65294.c514503482@nixpkgs.nixlore.dev>
In-Reply-To: <65294@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#issuecomment-514503482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to mention the issue you had with checking the closure size.

You should do it like
```
 nix path-info -S -f . linkchecker
```

`-f .` does "evaluate FILE rather than the default" (so nixpkgs) then you give it the attribute name.
And not all of the checkboxes need to be checked, it's more of a suggestion of things to do to help the reviewer. (strongly encouraged).
