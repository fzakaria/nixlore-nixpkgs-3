From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix thumbnails generation in nautilus
Date: Fri, 22 Feb 2019 11:22:44 +0000
Message-ID: <56188.c466364775@nixpkgs.nixlore.dev>
In-Reply-To: <56188@nixpkgs.nixlore.dev>
References: <56188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56188#issuecomment-466364775
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would add a dependency from nautilus to all the potential thumbnailers. I quite like the flexibility in here. But `/run/current-system/bin` may be a better pick. In vanilla nautilus they mount 
```
"--ro-bind", "/usr", "/usr",
"--ro-bind", "/lib", "/lib",
"--ro-bind", "/lib64", "/lib64",
"--symlink", "usr/bin", "/bin",
```
