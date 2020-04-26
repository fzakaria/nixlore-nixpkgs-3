From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: two single quoted string escaping not comprehensive
Date: Sun, 26 Apr 2020 10:39:56 +0000
Message-ID: <86021.c619526811@nixpkgs.nixlore.dev>
In-Reply-To: <86021@nixpkgs.nixlore.dev>
References: <86021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86021#issuecomment-619526811
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But probably I'm missing something.

IIRC this is indeed problematic and AFAIK a known problem.

There are of course dirty hacks to circumvent this, e.g.:
```nix
let foo = "'" + ''''${foo}'';
in ''text ${foo} text''
```

And it should be possible to create a nicer library function for such (luckily rare) use-cases, but I don't think there is one yet.
