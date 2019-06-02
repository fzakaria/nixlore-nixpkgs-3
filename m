From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should simple setcap/setuid modules be kept in NixOS?
Date: Sun, 02 Jun 2019 19:06:20 +0000
Message-ID: <50480.c498057053@nixpkgs.nixlore.dev>
In-Reply-To: <50480@nixpkgs.nixlore.dev>
References: <50480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50480#issuecomment-498057053
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - programs.wireshark
> A good example, I guess, especially given that best practice is probably tcpdump for straightforward privileged capture and wireshark (maybe even sandboxed) for dissection of packets without fear of One More Wireshark Dissector Bug leading to something bad done as root…

That's actually a sort of terrible example. Basically because what you just described is how many people would go about it - either `sudo tcpdump` or adding `dumpcap` as a setuid root. What the module actually does is:

```nix
security.wrappers.dumpcap = {
  source = "${wireshark}/bin/dumpcap";
  capabilities = "cap_net_raw+p";
  owner = "root";
  group = "wireshark";
  permissions = "u+rx,g+x";
};
```

Wireshark does not run as root, the program `dumpcap`, which has about the same attack surface as `tcpdump -w`, runs with the raw network access capability. This is way way safer than running as root.

Speaking more generally: I would say keep the setcap wrappers as they are better than sudo or setuid and slightly more difficult for users to add. Dropping setuid wrappers seems fine though, especially if there's a configuration error that tells you how to add them yourself for the transition.
