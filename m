From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Thu, 16 Apr 2020 11:10:05 +0000
Message-ID: <84633.c614584249@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-614584249
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By writing the PR I found one more issue that could be problematic...
```
# Test that existing cert is older than new cert
KEY=${spath}/certificates/${keyName}.key
if [ -e $KEY -a $KEY -nt key.pem ]; then
  (...)
fi
```

In the simp_le age, the key.pem file was reused at each run. It’s not the case in lego, unless we use the `--reuse-key`.

I’m not concerned with this change but I know this can have a big consequence for people who use key pinning (I’m not sure of the name, I’m thinking of the feature where the web server says to the browser "My public key is _Foo_, if I give you any certificate with a different public key in the next year be worried").

Maybe we should add something about it in the documentation? (note that since there is no migration from switching from simp_le to lego people who use that will already have issues about this feature)
