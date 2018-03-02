From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: init at 0.1.0
Date: Fri, 02 Mar 2018 12:11:10 +0000
Message-ID: <36182.c369905115@nixpkgs.nixlore.dev>
In-Reply-To: <36182@nixpkgs.nixlore.dev>
References: <36182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36182#issuecomment-369905115
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the author:
```
$ poorZFS.py -f /reed-solomoned-data /strong

This command will mount a FUSE-based filesystem in /strong (using the
/reed-solomoned-data directory to store the actual files and their "shielded"
versions). Any file you create in /strong, will in fact exist under
/reed-solomoned-data and will also be shielded there (via freeze.sh). When opening
for reading any file in /strong, data corruption is detected (via melt.sh) and in
case of corruption the file will be corrected using the Reed-Solomon "shielded"
version of the file (which is stored alongside the original, and named as
originalFilename.frozen.RS). The .frozen.RS versions of the files are not visible in
the /strong directory, and are automatically created (in /reed-solomoned-data) when a
file (opened for writing or appending) is closed. I coded this mini-fs using
Python-FUSE in a couple of hours on a boring Sunday afternoon, so don't trust your
bank account data with it... It's just a proof of concept (not to mention dog-slow -
due to the necessary data interleaving). Still, if your machine is only equipped with
one drive, this will in fact transparently shield you against bad sectors, faulty
power supplies, messy IDE cabling, etc.
```

There are obviously better alternatives to this.
