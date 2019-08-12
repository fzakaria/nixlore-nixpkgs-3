From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Mon, 12 Aug 2019 13:42:11 +0000
Message-ID: <61949.c520429735@nixpkgs.nixlore.dev>
In-Reply-To: <61949@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#issuecomment-520429735
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on backporting. This can be worked around effectively using

```
networking.networkmanager.extraConfig = ''
 [main]
 rc-manager=resolvconf
'';
```

as mentioned by @talyz on the issue that prompted this, or by defining `networking.nameservers` to be non-empty.
