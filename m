From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Sun, 21 Jun 2020 06:39:27 +0000
Message-ID: <83171.c647086000@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-647086000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems "!" has the special meaning "disable password login". This was documented in the option `security.initialRootPassword` but the description is gone after its deprecation (f496c3cbe4a6a2db88892d14609618e449744ed6). I still don't understand how or why this happens when `mutableUsers = false`.

EDIT:
`passwd(1)` says:
```
       -l, --lock
           Lock the password of the named account.
           This option disables a password by
           changing it to a value which matches no
           possible encrypted value (it adds a '!' at
           the beginning of the password).
```

Whatever the reason, locking the user out is intended so it should be ignored by the check. I'll open a PR soon.
