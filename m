From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passff-host: incorrect location for Firefox native messaging host manifest
Date: Sat, 28 Mar 2020 11:42:31 +0000
Message-ID: <73090.c605435297@nixpkgs.nixlore.dev>
In-Reply-To: <73090@nixpkgs.nixlore.dev>
References: <73090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73090#issuecomment-605435297
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this working like this:

```nix
with pkgs; [
  (firefox.override { extraNativeMessagingHosts = [ passff-host ]; })
]
```

No need to install `passff-host` directly. Perhaps this issue can be closed?
