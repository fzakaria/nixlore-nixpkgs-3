From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage-packages: keep versioned aliases for default packages
Date: Tue, 19 Jul 2016 20:28:04 +0000
Message-ID: <14643.c233755463@nixpkgs.nixlore.dev>
In-Reply-To: <14643@nixpkgs.nixlore.dev>
References: <14643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14643#issuecomment-233755463
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a specific version of a Hackage package, please use:

```
`callHackage "my-package" "my-version" {}` 
```

The `haskellPackage` set itself is not going to keep old versions around any longer since we can generate any Hackage package we want on the fly.
