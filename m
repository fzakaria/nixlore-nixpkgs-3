From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 02:16:25 +0000
Message-ID: <14680.c278208991@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278208991
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I created a user

```
useradd --system -d /var/empty -s $(which nologin) -g nixbld nixbld1
```

and verified it does belong to the group

```
# groups nixbld1
nixbld1 : nixbld
```

But oddly still get the same

    error: the build users group 'nixbld' has no members
