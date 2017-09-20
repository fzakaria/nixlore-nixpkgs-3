From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 22:56:16 +0000
Message-ID: <29581.c331003795@nixpkgs.nixlore.dev>
In-Reply-To: <29581@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#issuecomment-331003795
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I've had a chance to use this a bit, I realise that the actual keytab path that rpc-gssd will use is configurable using `/etc/nfs.conf`: http://git.linux-nfs.org/?p=steved%2Fnfs-utils.git&a=search&h=HEAD&st=grep&s=krb5.keytab

So even if this PR is applied, changing the location of the `keytabPath` from the default (`/etc/krb5.keytab`) won't work without creating an `/etc/nfs.conf` like this:

```
[gssd]
keytab-file=/actual/path/to/krb5.keytab
```

I will try to do this in a future PR though, I'd like this one to address the fact that it doesn't start at all!
