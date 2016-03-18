From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-plugins: init vimpreviewpandoc with python plugins and bugfixes
Date: Fri, 18 Mar 2016 08:14:32 +0000
Message-ID: <13575.c198247377@nixpkgs.nixlore.dev>
In-Reply-To: <13575@nixpkgs.nixlore.dev>
References: <13575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13575#issuecomment-198247377
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So now it's good to merge?

Not really. The build fails and ends with 

```
  File "/tmp/nix-build-python3.5-htmltreediff-0.1.2.drv-0/htmltreediff-v0.1.2-src/htmltreediff/cli.py", line 11
    print diff(html_a, html_b, cutoff=0.0, pretty=True)
             ^
SyntaxError: invalid syntax
builder for â€˜/nix/store/p3s160655cmmx2l1khip8ng4ja6gn8i6-python3.5-htmltreediff-0.1.2.drvâ€™ failed with exit code 1
[31;1merror:[0m build of â€˜/nix/store/p3s160655cmmx2l1khip8ng4ja6gn8i6-python3.5-htmltreediff-0.1.2.drvâ€™ failed
[31mThe invocation of "nix-build -A vimPlugins.pluginnames2nix -A actdiag -A neovim-qt -A nwdiag -A python27Packages.seqdiag -A vimPlugins.vimpreviewpandoc -A python35Packages.pandocfilters -A python27Packages.pandocfilters -A python35Packages.htmltreediff -A vimPlugins.vim-pandoc-after -A blockdiag -A neovim -A python27Packages.htmltreediff -A asciidoc-full-with-plugins /home/travis/.nox/nixpkgs" failed[0m
```

htmltreediff is not compatible with python3, and therefore vimpreviewpandoc only works with python2, which is OK for me but might not be in general.
Then again, how do we declare this properly?
