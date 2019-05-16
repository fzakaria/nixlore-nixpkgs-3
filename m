From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Make systemd support configurable
Date: Thu, 16 May 2019 17:47:29 +0000
Message-ID: <61581.c493166671@nixpkgs.nixlore.dev>
In-Reply-To: <61581@nixpkgs.nixlore.dev>
References: <61581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61581#issuecomment-493166671
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the discussion in #61580, I'd restructure this all to look something like this:

```nix
{ version
, useSystemd ? true
...
}:

let
  # systemd doesn't build with musl, and can't work on darwin
  # see #61580 for information & discussion about musl support
  systemdCompatibleEnv = !stdenv.isDarwin && !stdenv.hostPlatform.isMusl;

  # only postgresql 9.6 and later support systemd notifications
  systemdServerSupport = stdenv.lib.versionAtLeast "9.6" version;

  # enable if asked, iff the prior conditions are met
  shouldEnableSystemd = useSystemd && systemdCompatibleEnv && systemdServerSupport;
in
  # ...

  buildInputs = ... lib.optional shouldEnableSystemd [ systemd ] ...
```
