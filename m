From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Tue, 19 Jul 2022 20:52:26 +0000
Message-ID: <78535.c1189539068@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-1189539068
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snicket2100 Please excuse the enormous delay. The difference between my and your config is indeed that I do not have any IPP Everywhere printer, and your diagnosis seems right hat IPP everywhere printers cannot rebuild when they are offline.

From the current manpage of the `lpadmin -m` [option](https://www.cups.org/doc/man-lpadmin.html):
```
Sets a standard PPD file for the printer from the model directory or using one of the driver interfaces. Use the -m option with the lpinfo(8) command to get a list of supported models. The model "raw" clears any existing PPD file and the model "everywhere" queries the printer referred to by the specified IPP device-uri. Note: Models other than "everywhere" are deprecated and will not be supported in a future version of CUPS.
```

The “queries the printer referred to by the specified IPP device-uri” specifically sounds like what you have experienced back then already. As the following deprecation note sounds quite concerning and might threaten the NixOS declarative printer configuration, I wanted to ask where you went from there and whether you found a solution that we might are able to integrate for whenever that deprecation notice actually becomes reality.
