From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Nix store via SSH
Date: Wed, 14 Oct 2020 08:28:10 +0000
Message-ID: <76860.c708246617@nixpkgs.nixlore.dev>
In-Reply-To: <76860@nixpkgs.nixlore.dev>
References: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860#issuecomment-708246617
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What solved `error: cannot connect to 'myhost'` for me was to once run nix-build as root and then to confirm to add `myhost` to root's `known-hosts`:
 ```
sudo nix-build ... --option extra-substituters ssh://myhost
```
