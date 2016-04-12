From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy Can't find local directories "Local Media Dir does not exist"
Date: Tue, 12 Apr 2016 14:48:49 +0000
Message-ID: <8959.c208943661@nixpkgs.nixlore.dev>
In-Reply-To: <8959@nixpkgs.nixlore.dev>
References: <8959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8959#issuecomment-208943661
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CestDiego Your `..` directory, namely `/home/jarvis`, has a permission set of 700 but it should also have `o+x` (701) so that other users like `mopidy` can enter your home directory.

Note that to read the contents of directories addtionally`+r` is required, so other users can't list the files in the home directory. Another option would be putting the music directory into another path and make it also readable & writeable by your user and just use a symbolic link for `/home/jarvis/Music/mopidy`.
