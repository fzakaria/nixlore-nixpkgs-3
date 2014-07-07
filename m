From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add dwb-wrapper for plugin support
Date: Mon, 07 Jul 2014 17:29:51 +0000
Message-ID: <3131.c48209859@nixpkgs.nixlore.dev>
In-Reply-To: <3131@nixpkgs.nixlore.dev>
References: <3131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3131#issuecomment-48209859
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is because dwb is built with gkt3 and the flashplugin is build against gtk2 and you cannot mix gtk2 and gtk3 in a process. I guess there are two options:

```
- building dwb with gtk2
- using nspluginwrapper
```

For me it would be ok to build dwb with gtk2, I had no strong reasons for gtk3 when packaging dwb.
