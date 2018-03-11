From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mt-940: fix build
Date: Sun, 11 Mar 2018 13:36:08 +0000
Message-ID: <36784.c372116091@nixpkgs.nixlore.dev>
In-Reply-To: <36784@nixpkgs.nixlore.dev>
References: <36784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36784#issuecomment-372116091
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Unfortunately, it seems like tests fail for `python3`:
```
% nix build -f . python3Packages.mt-940
builder for '/nix/store/b6b9ph7485d1rcn5h95rama3v62c5zxm-python3.6-mt940-v4.10.0.drv' failed with exit code 1; last 10 log lines:
  self = <encodings.ascii.IncrementalDecoder object at 0x7ffff06321d0>
  input = b':20:STAR1\xc3\x9cT\xc3\x9fUMS\n:25:51230800/0000007055\n:28C:00027/00001\n:60F:C100318EUR380115,77\n:61:1003190319CR...ftrag?21\xc3\x9cberweisung:19.03.2010?22Anzahl Posten :\n7?23Anw-Nr.: 69725663086?34540\n:62F:C100319EUR131193,19\n-\n'
  final = True

      def decode(self, input, final=False):
  >       return codecs.ascii_decode(input, self.errors)[0]
  E       UnicodeDecodeError: 'ascii' codec can't decode byte 0xc3 in position 9: ordinal not in range(128)

  /nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/lib/python3.6/encodings/ascii.py:26: UnicodeDecodeError
  ===================== 5 failed, 95 passed in 2.18 seconds ======================
```
Maybe we should just disable tests for `python3`?
