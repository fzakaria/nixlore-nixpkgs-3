From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iproute2's buildFlags do not reference the derivation
Date: Thu, 22 Mar 2018 16:28:40 +0000
Message-ID: <23625.c375369910@nixpkgs.nixlore.dev>
In-Reply-To: <23625@nixpkgs.nixlore.dev>
References: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625#issuecomment-375369910
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do this for now:
```
  environment.etc."iproute2/rt_tables".text = ''
    200 hetzner
  '';
```
