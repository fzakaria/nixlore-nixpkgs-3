From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Thu, 29 Mar 2018 07:30:02 +0000
Message-ID: <38024.c377148309@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-377148309
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, an in both cases you get the file with `fetchurl` and put it where `make` expects it so it doesn't need to be refetched. I guess you could find yet another way to structure this; I think for a single single-use fetch it is more typical to put the `fetchurl` invocation in the same `.nix` file.
