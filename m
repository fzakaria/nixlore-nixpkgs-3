From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with error: Nix daemon out of memory
Date: Sun, 11 Mar 2018 19:19:10 +0000
Message-ID: <36799.c372141223@nixpkgs.nixlore.dev>
In-Reply-To: <36799@nixpkgs.nixlore.dev>
References: <36799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36799#issuecomment-372141223
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding swap helped. Created 4GiB file and used it as swap. What I saw is that nix-daemon usually want reasonable amount of ram, but I saw one spike that required 1.4GiB - with my free ram ~1.0GiB that probably caused the error.
The thing is that previous year I had the same amount of RAM and I have never seen this out of memory error. Something has change in few last days?
Feel free to close this issue...
