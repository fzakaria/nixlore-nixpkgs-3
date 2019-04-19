From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Fri, 19 Apr 2019 10:52:18 +0000
Message-ID: <54739.c484850316@nixpkgs.nixlore.dev>
In-Reply-To: <54739@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#issuecomment-484850316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is digging up quite an old PR, but could we not simply set

```
  disabled = !(isPy27 && cornice.version == "0.17");
```

to stop this appearing to be a "broken" package?
