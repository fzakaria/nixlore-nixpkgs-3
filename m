From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Tue, 24 Mar 2020 07:04:18 +0000
Message-ID: <65211.c603064560@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-603064560
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this same scenario myself. My thought was to do something like

```
installShellCompletion \
  --zsh --exec “$out/bin/kitty + complete setup zsh” \
  --fish --exec “$out/bin/kitty + complete setup fish” \
  --bash --exec “$out/bin/kitty + complete setup bash”
```

but perhaps the stdin approach is better. Note that in both cases we actually need to throw in `--name` flags as well or it won’t know what to actually name the file.

In any case, this should go in a separate issue. If you want to file it that would be great, and please tag me on it.
