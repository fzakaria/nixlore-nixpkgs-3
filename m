From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngpp: init at 0.2.9
Date: Fri, 08 Jul 2016 08:17:35 +0000
Message-ID: <16782.c231302081@nixpkgs.nixlore.dev>
In-Reply-To: <16782@nixpkgs.nixlore.dev>
References: <16782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16782#issuecomment-231302081
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added testsSupport to the package and set them to true. The tests actually fail (`PNG++ FAILS TESTS (162 OF 1566 FAILED)`) at least due to a known bug with libpng-1.6.21 regarding _PNG_READ_16_TO_8_SUPPORTED_. 

Normally, the failure will break the make packaging process but I modified the make file to display the error in the build log instead. The previous issue regarding _PNG_READ_16_TO_8_SUPPORTED_ can be seen in the travis log thanks to that.

Anyhow, further issues with libpng-apng patches will likely surface later so the testsSupport arg will  mostly become useful for identifying bugs in libpng.

p.s. the other _common.mk_ modification is a bug fix necessary only for the tests. Without them, the PREFIX make flag works as intended.
