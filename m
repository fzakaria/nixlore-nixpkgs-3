From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: download-from-binary-cache.pl does not copy basic auth component of channel url
Date: Thu, 11 Aug 2016 00:57:59 +0000
Message-ID: <17656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17656
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Suppose you want a channel with private packages. I achieved this by running hydra behind nginx, and enabled auth_basic in nginx.

I add a channel like this:

`
nix-channel --add https://<user>:<password>@hydra.example.com my_hydra
`

and nix-channel --update goes well. However installing a package from that channel will fail
with a message like this:

`
download-from-binary-cache.pl: could not download ‘https://hydra.example.com/nix-cache-info’ (Curl error 22)
`

You will notice that the basic authentication information is not copied to the cache url.

[This issue](https://github.com/NixOS/nixpkgs/issues/13517) references adding a channel with an auth component in the url as a solution to enabling private channels, I think it should work.

A workaround  is to add the correct url to the nix.binaryCaches option in your configuration.nix,
however nix will treat that as a different cache and the error above will still be printed, even though the package will be installed.
## Technical details
- System: 16.03.1171.9cb194c (Emu)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.1171.9cb194c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17656
