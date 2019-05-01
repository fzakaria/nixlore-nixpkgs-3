From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:17:03 +0000
Message-ID: <60380.r232658988@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#pullrequestreview-232658988
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your package definition should rather live inside a file `pro.nix` under the existing `rambox` directory.

And in `all-packages.nix` you would call it like this:
```nix
rambox-pro = callPackage ../applications/networking/instant-messengers/rambox/pro.nix { };
```

It avoids creating another folder for variants of the same app
