From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sat, 31 Aug 2019 15:46:15 +0000
Message-ID: <66482.c526840807@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-526840807
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner I indeed missed that line!

It's part of `${pkgs.systemd}/example/sysctl.d/50-default.conf`:

```
# Use kernel.sysrq = 1 to allow all keys.
# See https://www.kernel.org/doc/html/latest/admin-guide/sysrq.html for a list
# of values and keys.
kernel.sysrq = 16
```

I'll update the release notes accordingly and file a follow-up PR, thanks!
