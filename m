From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Sat, 09 May 2020 18:08:27 +0000
Message-ID: <60157.c626214660@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-626214660
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the file name to `$(basename $out)` would require putting the file extension in the package name, which is far from ideal. `fetchzip` et al are sometimes used to install packages which require no build steps, and the package name in this case is set to `name-version` as usual. 

The unpacker should not check the extension at all. It should simply try unpacking with all available archivers, or consult `file` or a similar tool that parses file headers.
