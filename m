From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 22:18:48 +0000
Message-ID: <53769.c453276653@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#issuecomment-453276653
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching the directory structure would require you to patch the shell scripts. Something like:
```bash
substituteInPlace "$out"/bin/bfconvert \
  --replace "\$BF_DIR" "$out"/libexec
```
