From: "ivan-krukov" <ivan-krukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Sat, 16 Jan 2016 02:08:10 +0000
Message-ID: <2688.c172146474@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-172146474
X-GitHub-Login: ivan-krukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the same issue on a fresh El Capitan installation.
After seeing the error the first time, I have changed the `$url` on line `30` to `http`, and the installation completed (apparently) successfully.

``` bash
curl https://nixos.org/nix/install -O
sed -i '' 's/http/https/g' install
sh ./install
```
