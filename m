From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coreutils build fails with ZFS filesystem
Date: Tue, 16 Jul 2019 07:03:11 +0000
Message-ID: <64459.c511693043@nixpkgs.nixlore.dev>
In-Reply-To: <64459@nixpkgs.nixlore.dev>
References: <64459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64459#issuecomment-511693043
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # Perform this test only if "." is on a local file system.
> # Otherwise, it would fail e.g., on an NFS-mounted Solaris ZFS file system.
> ```

https://git.savannah.gnu.org/gitweb/?p=coreutils.git;a=blob;f=tests/du/basic.sh;h=7d82e16bc18078712a102db601ba051121a2b306;hb=HEAD#l61

Well… Points for trying, I guess? We should probably skip the test since it makes a bunch of not-necessarily-appropriate assumptions.
