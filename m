From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Tue, 14 Mar 2017 13:32:15 +0000
Message-ID: <23855.c286421437@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-286421437
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theory defeated; I thought ordering would matter here but:
```
$ nix-shell -p python2.pkgs.backports_ssl_match_hostname python2.pkgs.backports_shutil_get_terminal_size -I nixpkgs=. --run "python -c 'import backports.shutil_get_terminal_size'"
```

Works too.

EDIT: Oh, or do you think `sys.path` works differently than `PYTHONPATH` here? Could be possible...
