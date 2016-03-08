From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsutils not packaged?
Date: Tue, 08 Mar 2016 17:00:54 +0000
Message-ID: <13760.c193868151@nixpkgs.nixlore.dev>
In-Reply-To: <13760@nixpkgs.nixlore.dev>
References: <13760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13760#issuecomment-193868151
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, discoverability of those tools is pretty good:

```
$ command-not-found nslookup
The program ‘nslookup’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.bind
  nix-env -iA nixos.busybox

$ command-not-found dig
The program ‘dig’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.bind
```

I suppose that we could create a special packet for the client side tools by means of multiple outputs, etc. I might get around to making that change in BIND, but I won't complain if someone beats me to it.
