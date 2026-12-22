From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:14:06 +0000
Message-ID: <603760.r6466807708@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#pullrequestreview-6466807708
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Second pass, a couple of minor items. The most important thing I notice is that users 
with:
```
boot.initrd.secrets."/etc/cryptroot.key" = /path/key;
boot.initrd.network.ssh.enable = true;
```

will start getting errors.

This may be acceptable in terms of risks, not sure yet, I will think more for the third pass.
