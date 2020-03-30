From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 16:00:11 +0000
Message-ID: <83779.c606088112@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606088112
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. `debase` probably needs to be added to the `ruby-debug-ide` buildInputs. This scenario is not super well supported. Basically you want package debase, then inject it back into the bundlerApp useing the gemConfig attribute.

```
{ bundlerApp, defaultGemConfig
, debase // Packaged separately.
}:
bundlerApp {
  gemConfig = defaultGemConfig // {
    ruby-debug-ide = attrs: {
      buildInputs = [ debase ];
    };
  };
}
```
