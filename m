From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable extra configuration to the [Service] section
Date: Wed, 24 Oct 2018 19:21:02 +0000
Message-ID: <49069.c432794341@nixpkgs.nixlore.dev>
In-Reply-To: <49069@nixpkgs.nixlore.dev>
References: <49069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49069#issuecomment-432794341
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this not already addressed by `serviceConfig`?
E.g., the example usage for this option seems covered by
```nix
let # for syntax highlighting
serviceConfig = {
  PrivateTmp = true;
  /* ... */
};
```
and so on for any additional `[Service]` directives one might wish to add.
