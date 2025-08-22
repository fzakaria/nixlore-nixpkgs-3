From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Fri, 22 Aug 2025 18:15:04 +0000
Message-ID: <55674.c3215219392@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-3215219392
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I post to unstall this ticket.

In [Installing insecure packages @ Nixpkgs documentation](https://nixos.org/manual/nixpkgs/stable/#sec-allow-insecure),
it's possible to allow an insecure package with:
```nix
{ permittedInsecurePackages = [ "hello-1.2.3" ]; }
```
This allows to write something like:
```nix
{ permittedInsecurePackages = [ (builtins.toString pkgs.hello) ]; }
```
According to [Installing unfree packages @ Nixpkgs documentation](https://nixos.org/manual/nixpkgs/stable/#sec-allow-unfree), there's no equivalent option for unfree packages.

A possible solution to this ticket is adding the `permittedUnfreePackages` option:
```nix
{ permittedUnfreePackages = [ "hello-1.2.3" ]; }
```
This allows to write something like:
```nix
{ permittedUnfreePackages = [ (builtins.toString pkgs.hello) ]; }
```
This is a more readable alternative to `allowUnfreePredicate`, and it has the benefit that it works for permitted unfree packages defined in separates files.

A solution to the `allowUnfreePredicate` problem is given on the linked discourse. See the code below.
(source: <https://codeberg.org/AndrewKvalheim/configuration/src/commit/11794e595144500a6c2be706e42ed698b1788bb8/packages/nixpkgs-issue-55674.nix>)
```nix
{ config, lib, ... }:
let
  inherit (builtins) elem;
  inherit (lib) getName mkOption;
  inherit (lib.types) listOf str;
in
{
  # Pending https://github.com/NixOS/nixpkgs/issues/55674
  options.allowedUnfree = mkOption { type = listOf str; default = [ ]; };
  config.nixpkgs.config.allowUnfreePredicate = p: elem (getName p) config.allowedUnfree;
}
```
