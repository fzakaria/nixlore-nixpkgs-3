From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django: add 2.0 release
Date: Fri, 22 Dec 2017 20:04:21 +0000
Message-ID: <32852.c353666515@nixpkgs.nixlore.dev>
In-Reply-To: <32852@nixpkgs.nixlore.dev>
References: <32852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32852#issuecomment-353666515
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for this PR. I think `django-1.11` should still be supported since:

- django-2 drops python2 support as you mentioned (which is still the default python interpreter in nixpkgs)
- django-1.11 is a LTS release that will maintained longer than django-2.0

We could be just fine maintaining only 2 versions of django: latest and LTS.

If the `django` attribute points to the 2.0 branch, I’d like to have a `django_lts` that could be used like

```nix
pkgs.python3.override {
      packageOverrides = self: super: {
          django = self.django_lts;
      };
}
```

The other approach would be to have the `django` attrubute point to 1.11 branch and a new `django_latest` attribute.

I am fine with both approaches.
