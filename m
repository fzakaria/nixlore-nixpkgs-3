From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Fri, 12 Apr 2019 15:44:01 +0000
Message-ID: <57946.c482623392@nixpkgs.nixlore.dev>
In-Reply-To: <57946@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#issuecomment-482623392
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArdaXi It is fixed in #59361, `sudo` needed to be available in the PATH.

#57986 isn't fixed, I closed the issue because it seems an edge case to me: `nix-shell --pure -p bash zsh tomb pinentry --command "bash -c 'tomb -h'"` still fail but not when you replace `bash` by `zsh`.
