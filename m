From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for Windows in ansible
Date: Wed, 17 Jun 2015 14:09:12 +0000
Message-ID: <8349.c112816456@nixpkgs.nixlore.dev>
In-Reply-To: <8349@nixpkgs.nixlore.dev>
References: <8349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8349#issuecomment-112816456
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berdario `--arg` is applied at the end, nix does not know about `.override` or such stuff:

```
nix-build -E 'with import ./. {}; ansible.override { windowsSupport = false; }'
```
