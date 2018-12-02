From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix download hash
Date: Sun, 02 Dec 2018 21:46:52 +0000
Message-ID: <51405.c443545196@nixpkgs.nixlore.dev>
In-Reply-To: <51405@nixpkgs.nixlore.dev>
References: <51405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51405#issuecomment-443545196
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the hash is different for me, too
```
rasen@omicron ~/p/nixpkgs> nix-build -A jq.src --check
checking outputs of '/nix/store/mm0vjqh9pswlqahbryq24h3rr9k8qp1v-jq-1.6.tar.gz.drv'...

trying https://github.com/stedolan/jq/releases/download/jq-1.6/jq-1.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   602    0   602    0     0    671      0 --:--:-- --:--:-- --:--:--   670
100 1709k  100 1709k    0     0   445k      0  0:00:03  0:00:03 --:--:--  625k
warning: rewriting hashes in '/nix/store/wxib70mfqfw6i67cplpdwj79f1gs9qr9-jq-1.6.tar.gz'; cross fingers
fixed-output derivation produced path '/nix/store/ggjlgjx2fw29lngbnvwaqr6hiz1qhy8g-jq-1.6.tar.gz' with sha256 hash '0wmapfskhzfwranf6515nzmm84r7kwljgfs7dg6bjgxakbicis2x' instead of the expected hash '1a76f46a652i2g333kfvrl6mp2w7whf6h1yly519izg4y967h9cn'
error: build of '/nix/store/mm0vjqh9pswlqahbryq24h3rr9k8qp1v-jq-1.6.tar.gz.drv' failed
```

@GrahamcOfBorg build jq
