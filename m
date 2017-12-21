From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: Explicit `checkPhase`
Date: Thu, 21 Dec 2017 12:11:53 +0000
Message-ID: <32935.c353335955@nixpkgs.nixlore.dev>
In-Reply-To: <32935@nixpkgs.nixlore.dev>
References: <32935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32935#issuecomment-353335955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The write errors can be fixed by adding

```
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
```
