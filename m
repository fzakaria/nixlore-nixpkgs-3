From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 19 Aug 2019 08:26:19 +0000
Message-ID: <66528.c522466831@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-522466831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I forgot about `libunistring` tests &ndash; those get broken, and we use that version as the final library.  Hopefully that can be fixed easily somehow.

For reference, I really verified that glibc IDN works in master, gets broken here and fixed by my patch.  Simple test is to check if `${glibc.bin}/bin/getent ahosts háčkyčárky.cz` gives empty output or something like
```
2001:1488:0:3::5 STREAM háčkyčárky.cz
2001:1488:0:3::5 DGRAM  
2001:1488:0:3::5 RAW    
217.31.205.51   STREAM 
217.31.205.51   DGRAM  
217.31.205.51   RAW    
```
_You may note that SW very often doesn't rely on glibc support, usually by using libidn* directly (even our `ping` command), so the issue probably wouldn't be a big deal._
