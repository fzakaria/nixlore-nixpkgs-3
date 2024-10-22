From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Tue, 22 Oct 2024 18:11:14 +0000
Message-ID: <11908.c2429935293@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-2429935293
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a very complex GitHub search that appears to match services that run as root (excluding ones that explicitly specify `User = "root"`, or which have `systemd.packages` set):

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3Anixos+%28AND+lang%3Anix+AND+%28systemd+AND+%2Fservices+%3D+%7B%2F+AND+%2F%5Ba-z%5C-%5D*+%3D%2F%29+OR+%28%2Fsystemd.services.%5Ba-z%5C-%5D*+%3D%2F%29%29+AND++%28NOT+%2FDynamicUser+%3D+true%3B%24%2F+NOT+%2FUser+%3D+%22root%22%3B%24%2F+NOT+%22boot.initrd.systemd.services%22+NOT+%22systemd.packages%22%29&type=code
