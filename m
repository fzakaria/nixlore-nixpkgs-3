From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Does not work since I'm on kernel 4.*, worked with 3.18.*
Date: Sat, 10 Oct 2015 17:47:12 +0000
Message-ID: <10203.c147112287@nixpkgs.nixlore.dev>
In-Reply-To: <10203@nixpkgs.nixlore.dev>
References: <10203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10203#issuecomment-147112287
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution to this was changing

```
services.virtualbox.host.enable = true;
```

to

```
virtualisation.virtualbox.host.enable = true;
```

---

I'm really curious why the old syntax didn't end up in a syntax error or something like this.
