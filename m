From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kwi: 0.2.0 -> 0.3.0
Date: Fri, 25 Dec 2026 17:15:11 +0000
Message-ID: <606347.rc5056238825@nixpkgs.nixlore.dev>
In-Reply-To: <606347.patch.dca0e8d5f43c@nixpkgs.nixlore.dev>
References: <606347@nixpkgs.nixlore.dev> <606347.patch.dca0e8d5f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606347#discussion_r5056238825
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225171511.imqYqu-SBRPt8anGANvnSDCjRNyNVmKo-D0fZRXWSvU@z>

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix

```suggestion
    substituteInPlace src/build/libsystem_override.sh \
      --replace-fail /usr/bin/ "" \
      --replace-fail /bin/chmod chmod \
      --replace-fail /bin/cp cp \
      --replace-fail /bin/mkdir mkdir \
      --replace-fail /bin/rm rm
  '';
```

need this for darwin
