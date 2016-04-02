From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 02 Apr 2016 22:42:13 +0000
Message-ID: <14392.c204815425@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-204815425
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that if GDB can attach to another process owned by the same user, the same is possible for any other process. If some process becomes compromised, this could allow an attacker to access secret memory, such as SSH key material from a `ssh-agent` process, browser cookies, GPG keys, etc. Other real attacks include session hijacking and arbitrary code injection.
