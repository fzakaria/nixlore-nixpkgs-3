From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Sat, 03 Mar 2018 15:54:39 +0000
Message-ID: <36226.c370157727@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370157727
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that 
> ```nix
> {
>   enableAllSupported = builtins.filter (x: x.available);
> }
> ```
> may be a better implementation for multiple-input version, but I do want a single-input marker for optional inputs.

Hm, why not something like (replace `supported` with `available` if so desired, but I still think `available` is too lax for this)

```
whenSupported = optional (x: x.supported)
whenSupporteds = builtins.filter (x: x.supported)

```

with the intended use similar to `optional` and `optionals` then?
