From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 16 Nov 2015 14:15:59 +0000
Message-ID: <10306.c157042942@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-157042942
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: A split seems necessary to be whether it be named `thunar-build` or `thunarx-2-dev` cause
otherwise, we get circular dependencies in the form:

```
thunar -> myPlugin
myPlugin -> thunar
```

which is broken using:

```
thunar -> myPlugin
thunar -> thunar-build
myPlugin -> thunar-build
```

Maybe other approaches exist. Any idea?
