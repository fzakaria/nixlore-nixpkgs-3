From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsv: fix source
Date: Wed, 16 Dec 2026 11:36:56 +0000
Message-ID: <603142.r6370317031@nixpkgs.nixlore.dev>
In-Reply-To: <603142@nixpkgs.nixlore.dev>
References: <603142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603142#pullrequestreview-6370317031
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah yeah ofc:
```
$ nix-build -A libsv.src
/nix/store/s1rgihwa60yckzqdljcspk112iziacl6-source
```
```
$ nix-build -A libsv.src --check
checking outputs of '/nix/store/8qins4shi1z3axc45rwdqzbnwr1diclp-source.drv'...

trying https://github.com/uael/sv/archive/refs/tags/v1.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
