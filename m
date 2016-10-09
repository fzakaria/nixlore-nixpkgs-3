From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Sun, 09 Oct 2016 22:18:17 +0000
Message-ID: <17015.c252516939@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-252516939
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this patch:

```
# nix-shell -I nixpkgs=$(pwd) -p cloud-utils --pure

[nix-shell:~/nixpkgs]$ growpart /dev/xvda 1
FAILED: sfdisk not found
```

Looks like more to fix. Note: sfdisk is in util-linux.
