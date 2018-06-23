From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Python discussion and Python and Plone development
Date: Sat, 23 Jun 2018 19:22:31 +0000
Message-ID: <13244.c399702392@nixpkgs.nixlore.dev>
In-Reply-To: <13244@nixpkgs.nixlore.dev>
References: <13244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13244#issuecomment-399702392
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder, how many there are using buildout-based development with nix? @cillianderoiste? I have a team using nix with buildout but the current version of `pythonPackages.zc_buildout_nix` should just work.

@cillianderoiste I do have one more patch locally for my team for `zc_buildout_nix`:

```
    postInstall = ''                                                            
      sed -i "s|import sys|import sys\nimport os\nsys.executable = os.path.join(sys.prefix, 'bin', os.path.basename(sys.executable))|" $out/bin/buildout
      cat $out/bin/buildout                                                     
    '';
```

It fixes zc.buildout-generated scripts to have python interpreter with zc.buildout available. Of course, it does not prevent garbage collection of those envs. Maybe I should propose that as a patch for `zc_buildout_nix`...
