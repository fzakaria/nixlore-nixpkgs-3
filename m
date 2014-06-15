From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Sun, 15 Jun 2014 10:33:00 +0000
Message-ID: <2355.c46112298@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-46112298
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just tried your changes over 14.04 and there is a problem building the env on an i686 system:

```
building /nix/store/gk3fnsd8n5a2j7ky3lp58lwi9z818zr3-steam-chrootenv
cp: cannot overwrite non-directory 'lib/gcc' with directory '/nix/store/n5hl6lpm87mxf4qd8f2zq423al1gwdj9-gcc-4.8.2/lib/gcc'
builder for `/nix/store/g08jiv9281akwgx5kzk02lshlvz8h35f-steam-chrootenv.drv' failed with exit code 1
```

I'm sorry I don't have time to look in detail into this right now.

Aside from this, what was the problem before adding the additional libraries? I have latest steam (without your patches) and seems to work without problems. Thanks for this effort!
