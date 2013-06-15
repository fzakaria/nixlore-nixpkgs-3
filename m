From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 11:36:24 +0000
Message-ID: <627.c19495218@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19495218
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way to do this is to create a file `~/.nixpkgs/config.nix` that contains something like this:

```
{
  packageOverrides = pkgs:
  {
    openssh = pkgs.openssh.override { withKerberos = true; };
  }
}
```

or even

```
{
  packageOverrides = pkgs:
  {
    openssh = pkgs.appendToName "with-kerberos" (pkgs.openssh.override { withKerberos = true; });
  }
}
```

The path of that file is determined by the environment variable `$NIXPKGS_CONFIG`.
