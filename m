From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Mon, 19 Aug 2019 07:17:53 +0000
Message-ID: <65211.c522444793@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-522444793
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (btw do we really need the _exa ? this could be deduced from pname ?)

Yes because the pname isn't necessarily the same thing as the executable name, and the package could install multiple executables.

> What's hard about defining :
> `zshCompletionFiles = [ "_exa=contrib/completions.zsh" ];`
> […]
> Then the installPhase could natively install the completion (rather than a setupHook).

How do you get people to write this

```
zshCompletionFiles = [ "_exa=contrib/completions.zsh" ];
installPhase = ''
  installShellFiles $zshCompletionFiles
'';
```

when they could just write

```
installPhase = ''
  installShellFiles _exa=contrib/completions.zsh
'';
```

Especially since this approach doesn't even handle edge cases like paths that have spaces in them (Nix arrays get exposed to bash just as space-separated strings, and if you escape the elements of the array, you then need to pass the whole thing to `eval` to get it to handle the escapes/quotes properly, so that's actually `eval installShellFiles $zshCompletionFiles`).
