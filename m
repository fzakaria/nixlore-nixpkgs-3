From: "sylvainf911" <sylvainf911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS shell handling is broken for network users
Date: Mon, 03 Jan 2022 22:21:46 +0000
Message-ID: <21562.c1004398065@nixpkgs.nixlore.dev>
In-Reply-To: <21562@nixpkgs.nixlore.dev>
References: <21562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21562#issuecomment-1004398065
X-GitHub-Login: sylvainf911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `ldap.daemon.extraConfig` and add a `map` for `loginShell`:

```
ldap.daemon.extraConfig = ''
  map passwd loginShell "/run/current-system/sw/bin/bash"
'';
```

The directive rewrites the `loginShell` entry from LDAP to the value specified. It does not handle the fact that users can use different shells but at least they can login.
