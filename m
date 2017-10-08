From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: infinite recursion
Date: Sun, 08 Oct 2017 08:27:13 +0000
Message-ID: <30190.c334991289@nixpkgs.nixlore.dev>
In-Reply-To: <30190@nixpkgs.nixlore.dev>
References: <30190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30190#issuecomment-334991289
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are willing to use the command line to change the path, you might as well set it in the NIX_PATH or with the `-I` option as such:
```
  nix-build -I my_relative_path=/home/of_random_files/foo.nix ...
```
and use the bracket notation for importing your environment:
```
{ ... }:
{
  imports = [  <my_relative_path> ];
}
```
Hydra let you change the NIX_PATH by adding other expressions if I recall correctly. If not, open an issue against Hydra.

As @danbst already replied on stack overlflow, there is no way for using an option to remove a module.  Or to be more precise, it is possible, but not acceptable within NixOS, and as such no.

There is no new issue here, only questions. => Closing.
