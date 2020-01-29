From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Wed, 29 Jan 2020 21:36:04 +0000
Message-ID: <78648.c579970991@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-579970991
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to get this to use /etc/skel? For instance, I might have some configuration like:

```
environment.etc."skel/.bashrc".text = ''
  export NIX_PATH="..."
'';
```

And would like it to work equally well with "immutableUsers" and useradd and pam_mkhomedir.
