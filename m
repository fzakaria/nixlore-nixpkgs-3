From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Tue, 27 Aug 2019 05:53:35 +0000
Message-ID: <60157.c525149557@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-525149557
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when `downloadedToTemp` is set, it might be still possible to fix the file extension:

https://github.com/NixOS/nixpkgs/blob/7a4a8e008988b64059e7b8f1ee5e30c0102a36e4/pkgs/build-support/fetchurl/builder.sh#L25

We just need to replace `file` with `$(basename $out)`.
