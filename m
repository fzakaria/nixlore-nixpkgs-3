From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prosody service
Date: Thu, 04 Sep 2014 10:29:18 +0000
Message-ID: <3960.c54448670@nixpkgs.nixlore.dev>
In-Reply-To: <3960@nixpkgs.nixlore.dev>
References: <3960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3960#issuecomment-54448670
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens thank you very much for your feedback!
The TODOS belong to my trouble with assertions. e.g. if a virtual host was defined, the corresponding domain property hast to be set.
This should fail:

```
services.prosody = {
  enable = true;
  virtualHosts.myHost = {
    enabled = true;
  };
};
```

This not:

```
services.prosody = {
  enable = true;
  virtualHosts.myHost = {
    domain = "my-domain.tld";
    enabled = true;
  };
};
```
