From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Sun, 03 May 2020 21:43:50 +0000
Message-ID: <86649.c623187116@nixpkgs.nixlore.dev>
In-Reply-To: <86649@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#issuecomment-623187116
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw the jitsi module now only uses global `extraConfig` to add [external component](https://prosody.im/doc/components#adding_an_external_component):
```
        Component "focus.${cfg.hostName}"
          component_secret = os.getenv("JICOFO_COMPONENT_SECRET")
```

I'm wondering whether it would make sense to extend the Prosody module with options for external components. The `os.getenv` probably makes this needlessly complicated so I guess just adding this snippet to `extraConfig` with `mkAfter` minimizes the chance of bad ordering of `extraConfig`s from multiple sources.
