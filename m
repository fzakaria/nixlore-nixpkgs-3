From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pkgconfig not configured inside FHS shell
Date: Sat, 16 May 2020 14:07:23 +0000
Message-ID: <51211.c629651446@nixpkgs.nixlore.dev>
In-Reply-To: <51211@nixpkgs.nixlore.dev>
References: <51211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51211#issuecomment-629651446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages split development files into a [separate `dev` output](https://nixos.org/nixpkgs/manual/#chap-multiple-output), which are not installed by default. You can enable them by adding:

```
  extraOutputsToInstall = [ "dev" ];
```

See [`buildFHSUserEnv` docs](https://nixos.org/nixpkgs/manual/#sec-fhs-environments).
