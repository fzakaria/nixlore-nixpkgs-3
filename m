From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove libfreetype.so from adoptopenjdk's derivation.
Date: Sat, 16 Mar 2019 15:53:25 +0000
Message-ID: <57750.c473552331@nixpkgs.nixlore.dev>
In-Reply-To: <57750@nixpkgs.nixlore.dev>
References: <57750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57750#issuecomment-473552331
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(i) seems to be the NixOS solution: use NixOS packages where possible.

So I'll leave this PR as it is. This changes the JRE to use NixOS's libfreetype, and hence benefit from libfreetype security updates. This fixes https://github.com/NixOS/nixpkgs/issues/57733 too.

A separate PR can split the JRE's shared libraries to a separate libs package, which will prevent similar issues from re-occurring.
