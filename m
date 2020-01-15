From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Wed, 15 Jan 2020 11:42:52 +0000
Message-ID: <58396.c574623527@nixpkgs.nixlore.dev>
In-Reply-To: <58396@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396#issuecomment-574623527
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae So you are sure it needs to be like:
```
security.sudo.extraRules = [
    (mkBefore {
        ...
    })
];
```

instead of 

```
security.sudo.extraRules = mkBefore [
    {
        ...
    }
];
```
?

Can't remember the details anymore and I'm not familiar with these, but when I was trying to make these work, I needed to use the latter one, otherwise there was no effect. So that's why I wanted to double-check.
