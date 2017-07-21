From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Fri, 21 Jul 2017 14:34:00 +0000
Message-ID: <26680.c317017435@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-317017435
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever you override a phase, you must call the pre- and post-hooks. For example,
```.nix
{
  installPhase = ''
    runHook preInstall

    # actual installPhase here

    runHook postInstall
  '';
}
```
