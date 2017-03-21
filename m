From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Tue, 21 Mar 2017 00:23:26 +0000
Message-ID: <24146.c287939082@nixpkgs.nixlore.dev>
In-Reply-To: <24146@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#issuecomment-287939082
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I prefer to make users conscious about the safety of their keys. An option like `dbPassword` kind of hides the fact that the key is stored in the world-readable Nix store. Of course documentation can help but not everybody reads that. 

The `dbPasswordFile` option forces users to think where they are going to store the key. 

Of course the old *unsafe* behaviour is easy to recreate using `pkgs.writeTextFile` as I [do in the test](https://github.com/NixOS/nixpkgs/pull/24146/files#diff-4f2d880218c011a3aa8ce640e167be5aR15).
