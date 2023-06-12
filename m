From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Mon, 12 Jun 2023 11:25:19 +0000
Message-ID: <59209.c1587136440@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-1587136440
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the problem arose because I was accidentially using `pkgs.bash` as my login shell (the default being `pkgs.bashInteractive`. So, whenever I had a project not using `bashInteractive`, I was using my default `bash` derivation without readline support. Since I have changed `pkgs.bash` to `pkgs.bashInteractive` in my NixOS configuration, the problem is gone, and I have readline support, even when a project does not use `bashInteractive` specifically. How is it for you?

EDIT: Maybe this is because, I do not use `--pure` when entering dev shells?
