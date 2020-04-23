From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 13:42:26 +0000
Message-ID: <85861.c618401446@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618401446
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkoe could you show `/var/lib/acme/.lego` on your server? I cant reproduce what you're describing. I only have one account for all the certificates I manage:
```

[root@arianvp:~]# tree /var/lib/acme/.lego/
/var/lib/acme/.lego/
├── accounts
│   └── acme-v02.api.letsencrypt.org
│       └── arian.vanputten@gmail.com
│           ├── account.json
│           └── keys
│               └── arian.vanputten@gmail.com.key
├── arianvp.me
│   ├── accounts -> ../accounts
│   └── certificates
│       ├── arianvp.me.crt
│       ├── arianvp.me.issuer.crt
│       ├── arianvp.me.json
│       └── arianvp.me.key
└── techstock.photos
    ├── accounts -> ../accounts
    └── certificates
        ├── techstock.photos.crt
        ├── techstock.photos.issuer.crt
        ├── techstock.photos.json
        └── techstock.photos.key

10 directories, 10 files

```
You might be running into a certificate rate limiting issue instead.  The `19.09` version of the module was vulnerable to this too and is not specific to the changes we  made.

 It is probably proliferating though because we are re-generating all your 10 certificates at the same time. However this is the nature of how NixOS's `switch-to-configuration` script works and I am not sure how to work around this issue.    If you had a nixos configuration with 20 certs in 19.09 and you tried to apply it at once it would cause rate-limits too.

To work around these issues, you could perhaps employ SANs. You can add extra SAN domains to a certificate through the
`security.acme.certs.<name>.extraDomains` option.
