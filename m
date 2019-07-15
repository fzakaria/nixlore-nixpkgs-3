From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: fix assertion
Date: Mon, 15 Jul 2019 19:00:35 +0000
Message-ID: <64387.c511528039@nixpkgs.nixlore.dev>
In-Reply-To: <64387@nixpkgs.nixlore.dev>
References: <64387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64387#issuecomment-511528039
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LDAP tests failed during nix-instantiate when I ran:

```sh
nix-build nixos/release.nix -A tests.ldap.x86_64-linux
```

The configuration there trips the assertion as it's currently written.
