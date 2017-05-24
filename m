From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With mlocate normal users cannot access /var/cache
Date: Wed, 24 May 2017 10:40:28 +0000
Message-ID: <26052.c303686821@nixpkgs.nixlore.dev>
In-Reply-To: <26052@nixpkgs.nixlore.dev>
References: <26052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26052#issuecomment-303686821
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by 
```
            install -m ${if isMLocate then "0750" else "0755"} -o root -g ${if isMLocate then "mlocate" else "root"} -d $(dirname ${cfg.output})
```
This line should be replaced by
```
mkdir -m 0755 -p /var/cache
```
and the `cfg.output` option should be removed since there is really no reason to make that path configurable.
