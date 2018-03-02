From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Fri, 02 Mar 2018 22:07:53 +0000
Message-ID: <36229.c370066854@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370066854
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say, if the assert *only* results from user error, and not any arbitrary broken packages situation, then the `assert` is fine. For example:
```nix
{ withFoo ? foo.meta.available, foo }:

assert withFoo -> foo.meta.available;
```
The assertion respects the default, so it would *only* fail in the presence of user overrides. And users should in fact only do overrides to make things *less* enabled. If some optional feature is needed downstream, but it in that downstream package's `meta.broken`.
