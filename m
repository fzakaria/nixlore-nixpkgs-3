From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Mon, 05 Oct 2015 16:07:40 +0000
Message-ID: <10231.c145583923@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-145583923
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos.org` configuration has:

```
              SSLProtocol All -SSLv2 -SSLv3
              SSLCipherSuite HIGH:!aNULL:!MD5:!EXP
              SSLHonorCipherOrder on
```

(i.e. it drops medium ciphers). This seems more maintainable to me than explicitly listing lots of ciphers.
