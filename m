From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 15:53:48 +0000
Message-ID: <11226.c158976275@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-158976275
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another strictness issue similar to #11094. `.override` needs to evaluate the original package to check whether it is a function or a set; that hits the assertions because aprutil is compiled without ssl/ldap support.
Moving the asserts down like

```
    optional ldapSupport (assert aprutil.ldapSupport && openldap != null; openldap) ++    # there is no --with-ldap flag
```

should work.
