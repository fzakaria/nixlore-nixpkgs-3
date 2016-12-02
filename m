From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup of Rmilter and Rspamd for spam filtering?
Date: Fri, 02 Dec 2016 12:55:57 +0000
Message-ID: <20715.c264448285@nixpkgs.nixlore.dev>
In-Reply-To: <20715@nixpkgs.nixlore.dev>
References: <20715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20715#issuecomment-264448285
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    rspamd.enable = true;
    rmilter.postfix.enable = true;
```
Snippet with milter socket will be add to postfix automatically.

@fpletz ``socketActivation=true;`` need for proper permissions, if you use domain socket.

Also on local usage:
```
    rmilter.rspamd.extraConfig = ''
      spamd_never_reject = true;
    ''
```
if you want to just mark spam, and not reject it (important if you forward mail from external MX to local host, otherwise spam will be bounced, not rejected)
