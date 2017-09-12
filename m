From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Tue, 12 Sep 2017 15:37:19 +0000
Message-ID: <29020.c328891772@nixpkgs.nixlore.dev>
In-Reply-To: <29020@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#issuecomment-328891772
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I haven't tried this at all, but maybe something like this this is an easier approach than fixing Python dll loading:
```
try:
   return cdll.LoadLibrary('@libcrypto@')
except OSError:
    if not lib:
        raise OSError('Cannot locate OpenSSL libcrypto')
    return cdll.LoadLibrary('@libcrypto@')
```
