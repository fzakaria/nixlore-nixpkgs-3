From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcdctl fails to add user
Date: Wed, 06 Jul 2022 04:37:43 +0000
Message-ID: <17872.c1175771990@nixpkgs.nixlore.dev>
In-Reply-To: <17872@nixpkgs.nixlore.dev>
References: <17872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17872#issuecomment-1175771990
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who just wants to get a temporary workaround (as adding user is really just a one-time thing), you can do:

```
sudo ln -s $(which stty) /bin/stty
```

To get a working etcdctl. Just remember to delete that file afterwards.
