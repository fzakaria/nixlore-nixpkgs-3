From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Sat, 17 Aug 2019 06:44:02 +0000
Message-ID: <65211.c522210643@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-522210643
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have any ideas on how to regain the ability to source shell completions from within `nix-shell`, I'm all ears. Maybe we could do something like encourage people to define a phase like

```nix
installShellFilesPhase = ''
installManPage doc/foobar.1
'';
```

and we could configure this automatically to run after `installPhase`, and then you could do something special with `nix-shell` that redefines those shell functions such that you can just invoke `installShellFilesPhase` and it would source the completions.

One downside to this approach is anyone who doesn't use the separate `installShellFilesPhase` wouldn't be compatible with the automatic sourcing for `nix-shell`.
