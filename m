From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cache is somehow invalidated when using a GitHub channel link
Date: Tue, 13 Dec 2016 17:52:27 +0000
Message-ID: <21124.c266810795@nixpkgs.nixlore.dev>
In-Reply-To: <21124@nixpkgs.nixlore.dev>
References: <21124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21124#issuecomment-266810795
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I am not sure if the difference is substantial or only in dependencies… Maybe upload the result of
```nix-store -qR /nix/store/5dwf61s27s6s1db5hf8s5lra9ydc9fx8-nixops-1.4.drv /nix/store/xfvb6nm5ir5q4yd5s82kvcqc8va6fqra-nixops-1.4.drv | xargs nix-store --export > nixops.drv.nar``` somewhere? Or maybe you could find the deepest derivation with no differing dependencies but different contents and post the diff here.
