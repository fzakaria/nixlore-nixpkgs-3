From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Tue, 11 Jun 2019 19:55:45 +0000
Message-ID: <62853.c500998778@nixpkgs.nixlore.dev>
In-Reply-To: <62853@nixpkgs.nixlore.dev>
References: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853#issuecomment-500998778
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Middle ground would be something like:
```
if stdenv.buildPlatform == stdenv.hostPlatform
  then [ cfgc.package ]
  else [ pkgs.buildPackages.openssh ]
```

That would address both potential closure size concerns and fix cross-compilation (if only a bit verbose).
