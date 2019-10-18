From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: add `pipe` function
Date: Fri, 18 Oct 2019 16:40:08 +0000
Message-ID: <71348.rc336578490@nixpkgs.nixlore.dev>
In-Reply-To: <71348.patch.b278733fb67e@nixpkgs.nixlore.dev>
References: <71348@nixpkgs.nixlore.dev> <71348.patch.b278733fb67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71348#discussion_r336578490
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -18,6 +18,26 @@ runTests {
> [...]
> +      concatStrings
> +    ];
> +    expected = ''
> +      3
> +      4
> +    '';
> +  };
> +

Maybe you could add a test that an empty pipe works as expected:

```suggestion

  testEmptyPipe = {
    expr = pipe 2 [];
    expected = 2;
  };
```
