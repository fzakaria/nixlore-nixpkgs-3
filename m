From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitLab does not know how to unpack source
Date: Fri, 02 Aug 2019 17:54:15 +0000
Message-ID: <65796.c517791198@nixpkgs.nixlore.dev>
In-Reply-To: <65796@nixpkgs.nixlore.dev>
References: <65796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65796#issuecomment-517791198
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't seem to fix this case. If I understand the code for [fetchFromGitLab](https://github.com/NixOS/nixpkgs/blob/d16e0f8dc3b600a5d501d31bb5e87bf000a51ae3/pkgs/build-support/fetchgitlab/default.nix) and [fetchzip](https://github.com/NixOS/nixpkgs/blob/d16e0f8dc3b600a5d501d31bb5e87bf000a51ae3/pkgs/build-support/fetchzip/default.nix) correctly, these bypass the unpack phase.
