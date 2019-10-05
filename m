From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: 3.57.0 -> 3.59.2
Date: Sat, 05 Oct 2019 11:08:37 +0000
Message-ID: <70160.c538640331@nixpkgs.nixlore.dev>
In-Reply-To: <70160@nixpkgs.nixlore.dev>
References: <70160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70160#issuecomment-538640331
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the imagemagick patch, you will see that the C code calls convert explicitly. And *any* program on the system can load libsane and thus call this code. Therefore any program can require convert on PATH. The only reasonable solution is to replace `convert` by an absolute path in the C file.
