From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Thu, 09 Mar 2023 20:42:53 +0000
Message-ID: <23912.c1462770738@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-1462770738
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who end up here, my problem was that for some reason `boot.tmpOnTmpfs` was set to `false`.

```bash
  boot.tmpOnTmpfs = true;
  boot.tmpOnTmpfsSize = "95%";
```

Tip: just change the value `95%` and inspect the result with `df -h`.
