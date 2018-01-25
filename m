From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question: Nix expression to obtain configured IPv4 DHCP address
Date: Thu, 25 Jan 2018 20:42:25 +0000
Message-ID: <34266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34266
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is is possible to write a NixOS expression, which obtains the IPv4 address of a given virtual networking interface configured via DHCP? 

It would be particularly nice if  `(builtins.head config.networking.interfaces.virtualinterface.ip4).address` would work, but AFAIK it will just return an empty string when it is configured as such. 

If this is not possible, how can I inject the output obtained into e.g. running an executable like `ip` into a service configuration value again? Running a command like `ip` is not "functional".

The reason I'd like DHCP to assign an IP address for the virtual interface is because the set of IP addresses available might not be known in general.
         
## Technical details

Currently interested in 17.09 release branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34266
