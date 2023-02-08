From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line in nix-shell
Date: Wed, 08 Feb 2023 18:00:47 +0000
Message-ID: <82732.c1423026278@nixpkgs.nixlore.dev>
In-Reply-To: <82732@nixpkgs.nixlore.dev>
References: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732#issuecomment-1423026278
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work-around:

```
$(readlink -f $(which initdb)) tmp
```
