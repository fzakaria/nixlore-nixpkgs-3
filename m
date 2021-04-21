From: "QuteBits" <QuteBits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't execute Meshroom
Date: Wed, 21 Apr 2021 10:35:31 +0000
Message-ID: <58389.c823960146@nixpkgs.nixlore.dev>
In-Reply-To: <58389@nixpkgs.nixlore.dev>
References: <58389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58389#issuecomment-823960146
X-GitHub-Login: QuteBits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stekke @tomberek @TrevtheForthDev and anyone for whom fixing the `zipimport.ZipImportError: can't decompress data; zlib not available` error is still relevant: Meshroom builds are distributed as `tar.gz` which have all needed python packages (including `zlib`) embedded. They are called via symlinks. Check if they are broken (go to `<meshroom-distribution>/aliceVision/bin` for example and do `ls -l`: you will either see almost every second entry being a symlink or almost every second entry having size 0, in which case it's broken).

The thing that broke it for me was: unzipping the Meshroom release on a Windows machine and then copying the folder to a linux machine. If that's your case, just copy the `tar.gz` directly to your linux machine where you intend to run Meshroom and then unzip it there (in that way symlinks will remain intact)
