From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pidgin wrapper and a patch to look for plugins
Date: Mon, 20 Oct 2014 10:13:14 +0000
Message-ID: <4577.c59722437@nixpkgs.nixlore.dev>
In-Reply-To: <4577@nixpkgs.nixlore.dev>
References: <4577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4577#issuecomment-59722437
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not for being used in plugins, but rather in the wrapper. I now have this in configuration.nix:

```
      (pidginWrapper.override {
        plugins = [ pidginotr ];
      })
```

With no need for ugly workarounds from #992.
