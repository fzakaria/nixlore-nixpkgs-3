From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox guest additions grsecurity desktop
Date: Tue, 07 Jun 2016 12:14:11 +0000
Message-ID: <16016.c224262042@nixpkgs.nixlore.dev>
In-Reply-To: <16016@nixpkgs.nixlore.dev>
References: <16016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16016#issuecomment-224262042
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably need to compile your own kernel, using the grsec autoconfiguration method, with the following options enabled:

```
GRKERNSEC_CONFIG_AUTO
GRKERNSEC_CONFIG_DESKTOP
GRKERNSEC_CONFIG_VIRT_GUEST
GRKERNSEC_CONFIG_VIRT_VIRTUALBOX
```

I don't use virtualbox so it's not a priority for me.
