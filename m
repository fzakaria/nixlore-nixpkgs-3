From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Thu, 30 Apr 2020 15:49:27 +0000
Message-ID: <86212.c621939113@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621939113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about not being precise enough, I used a random nixkpkgs `rev`, you will need to find a commit that has the old version of mesa and substitute that.

A sha256 hash is a binary string. For convenience (so you do not have to deal with non-printable characters), it is typically presented in base-16 encoding. So it is not enough to encode the base-16 encoding but you have to get the hash value by decoding it first:

```ShellSession
$ echo 5d22dad058d5c800d65a115f919da22938c50dd6ba98c5e3a183172d149840a4 |  xxd -r -p | base64
XSLa0FjVyADWWhFfkZ2iKTjFDda6mMXjoYMXLRSYQKQ=
```

Nix even has a convenience function for that:

```ShellSession
$ nix to-sri --type sha256 5d22dad058d5c800d65a115f919da22938c50dd6ba98c5e3a183172d149840a4
sha256-XSLa0FjVyADWWhFfkZ2iKTjFDda6mMXjoYMXLRSYQKQ=
```
