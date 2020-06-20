From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Sat, 20 Jun 2020 14:57:20 +0000
Message-ID: <83171.c647006093@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-647006093
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj My `hashedPassword`s are all generated using

```
$ echo notsecret | mkpasswd --stdin -m sha-512
$6$.wR5JrSCCS4D69$zSf.X9l4nrAkFJNv8vz6zlcA.c5aAbxOzb0/BD.mRHRuMUnwPsUWyJ0kPIpxBhiBiTpXkvJV6AzLYr5rDIbfM1
```

as the [documentation](https://nixos.org/nixos/options.html#users.extrausers.%3Cname%3F%3E.hashedpassword) suggests. They all fail the regex and generate the warning. Do you have an suggestion for what would be best practice for generating the hash?
